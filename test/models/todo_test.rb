require "test_helper"

class TodoTest < ActiveSupport::TestCase
  test "should not save todo without title" do
    todo = Todo.new(description: "This is a valid description.", status: "incomplete")
    assert_not todo.save, "Saved the todo without a title"
    assert_includes todo.errors[:title], "can't be blank"
  end

  test "should not save todo without description" do
    todo = Todo.new(title: "Valid Title", status: "incomplete")
    assert_not todo.save, "Saved the todo without a description"
    assert_includes todo.errors[:description], "can't be blank"
  end

  test "should not save todo without status" do
    todo = Todo.new(title: "Valid Title", description: "This is a valid description.")
    assert_not todo.save, "Saved the todo without a status"
    assert_includes todo.errors[:status], "can't be blank"
  end

  test "should not save todo with short title" do
    todo = Todo.new(title: "Hi", description: "This is a valid description of sufficient length.", status: "incomplete")
    assert_not todo.save, "Saved the todo with a title less than 3 characters"
    assert_includes todo.errors[:title], "is too short (minimum is 3 characters)"
  end

  test "should not save todo with short description" do
    todo = Todo.new(title: "Valid Title", description: "Short.", status: "incomplete")
    assert_not todo.save, "Saved the todo with a description less than 10 characters"
    assert_includes todo.errors[:description], "is too short (minimum is 10 characters)"
  end

  test "should not save todo with duplicate title" do
    Todo.create!(title: "Unique Title", description: "Initial description.", status: "incomplete")

    duplicate_todo = Todo.new(title: "Unique Title", description: "Another description.", status: "incomplete")
    assert_not duplicate_todo.save, "Saved the todo with a duplicate title"
    assert_includes duplicate_todo.errors[:title], "has already been taken"
  end

  test "should save a valid todo" do
    todo = Todo.new(title: "Valid Title", description: "This description is long enough.", status: "complete")
    assert todo.save, "Could not save the valid todo"
    assert todo.persisted?
  end
end
