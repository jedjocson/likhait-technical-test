class Api::CategoriesController < ApplicationController
  def index
    categories = Category.order(:name)
    render json: categories
  end

  def create
    category = Category.new(category_params)

    if validate_category_name(category.name)
      return render json: validate_category_name(category.name), status: :unprocessable_entity
    end

    if category.save
      render json: format_category(category), status: :created
    else
      render json: { errors: category.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def category_params
    params.require(:category).permit(:name)
  end

  def validate_category_name(name)
    if name.blank?
      return { error: "Name is required" }
    end
    if Category.exists?(name: name)
      return { error: "Category already exists" }
    end
    nil
  end

  def format_category(category)
    { id: category.id, name: category.name }
  end
end
