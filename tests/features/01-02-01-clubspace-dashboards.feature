Feature: A dashboard for each role of Club Space
  As one of the people of the space
  I want to land on the dashboard of my role, with the Club coach beside it
  So that what I need is the first thing I see

  Scenario Outline: The front page is the dashboard of the role
    Given I am a logged in user with the "<role>" user
     When I go to "/"
     Then I should see "<dashboard>"
      And I should see "<item>"
      And I should see "Edit profile"
      And the chat panel should be titled "Club coach"

    Examples:
      | role         | dashboard    | item               |
      | Club manager | Club manager | Coming fixtures    |
      | Coach        | Coach        | My teams' training |
      | Club member  | Club member  | My fixtures        |
      | Club parent  | Club parent  | My family          |
