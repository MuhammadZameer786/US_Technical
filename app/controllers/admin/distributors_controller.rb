# app/controllers/admin/distributors_controller.rb
module Admin
  class DistributorsController < ApplicationController
    include Pagy::Backend
    before_action :require_admin
    before_action :set_distributor, only: [ :show, :edit, :update, :destroy ]

    # List all distributors
    def index
      @pagy, @distributors = pagy(Distributor.all.order(:name), items: 1)
    end

    # Show specific distributor details and their SKUs
    def show
      # @distributor is set by set_distributor
      @skus = @distributor.skus.includes(:product)
    end

    def new
      @distributor = Distributor.new
      @distributor.users.build
    end

    def create
      @distributor = Distributor.new(distributor_params)

      if @distributor.save
        flash[:notice] = "Distributor created successfully."
        # Redirects back to the list of distributors
        redirect_to admin_distributors_path, notice: "Distributor and primary user created."
      else
        flash.now[:alert] = "Failed to create distributor. Please check the errors below."
        render :new, status: :unprocessable_entity
      end
    end

    def edit
    end

def update
      # 1. Convert params to a mutable Hash so we can modify it
      clean_params = distributor_params.to_h

      # 2. Check if we have nested users_attributes
      if clean_params["users_attributes"].present?
        # Iterate over each user (Rails uses a Hash with keys like "0", "1" for nested forms)
        clean_params["users_attributes"].each do |_index, user_attrs|
          # 3. If the password field is blank/empty, remove it entirely
          if user_attrs["password"].blank?
            user_attrs.delete("password")
            # If you have password_confirmation, delete that too
            user_attrs.delete("password_confirmation")
          end
        end
      end

      # 4. Pass the "cleaned" params to the update method
      if @distributor.update(clean_params)
        flash[:notice] = "Distributor updated successfully."
        redirect_to admin_distributors_path
      else
        flash.now[:alert] = "Failed to update distributor."
        render :edit, status: :unprocessable_entity
      end
    end

    def destroy
      @distributor.destroy
      flash[:notice] = "Distributor deleted successfully."
      redirect_to admin_distributors_path
    end

    private

    def set_distributor
      @distributor = Distributor.find(params[:id])
    end

def distributor_params
  params.require(:distributor).permit(:name, :currency,
    users_attributes: [ :id, :email, :password, :user_type ])
end
  end
end
