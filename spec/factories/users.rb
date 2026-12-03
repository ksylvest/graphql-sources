# frozen_string_literal: true

FactoryBot.define do
  factory :user do
    sequence(:name) { |index| "User ##{index}" }

    trait :with_avatar do
      after :build do |user|
        user.avatar.attach(Rack::Test::UploadedFile.new(File.join(__dir__, "files", "photo.png"), "image/png"))
      end
    end

    trait :with_photos do
      after :build do |user|
        user.photos.attach(Rack::Test::UploadedFile.new(File.join(__dir__, "files", "photo.png"), "image/png"))
      end
    end
  end
end
