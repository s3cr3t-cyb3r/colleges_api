class CollegesController < ApplicationController
    # Read (Index)
    def index
        colleges = College.all

        render json: colleges
    end
    
    # Read (Show)
    def show
        college = College.find_by(id: params[:id])

        if college
            # Happy Path
            render json: college
        else
            # Sad Path
            render json: { message: "College not found in database." }, status: :not_found
        end
    end

    # Create
    def create
        college = College.new(
            name: params[:name],
            acceptance_rate: params[:acceptance_rate],
            location: params[:location],
            applied: params[:applied],
            image_url: params[:image_url]
        )

        if college.save
            # Happy Path
            render json: college, status: :created
        else
            # Sad Path
            render json: { error: college.errors.full_messages }, status: :unprocessable_entity
        end
    end

    # Update
    def update
        college = College.find_by(id: params[:id])

        if college
            if college.update(
                name: params[:name] || college.name,
                acceptance_rate: params[:acceptance_rate] || college.acceptance_rate,
                location: params[:location] || college.location,
                applied: params[:applied] || college.applied,
                image_url: params[:image_url] || college.image_url
            )
                # Happy Path
                render json: college
            else
                # Sad Path - Failed to Update
                render json: { error: college.errors.full_messages }, status: :unprocessable_entity
            end
        else
            # Sad Path
            render json: { message: "College not found in database." }, status: :not_found
        end
    end

    # Destroy
    def destroy
        college = College.find_by(id: params[:id])

        if college
            # Happy Path
            college.destroy

            render json: { message: "College removed from database." }
        else
            # Sad Path
            render json: { message: "College not found in database." }, status: :not_found
        end
    end
end
