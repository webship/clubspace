Feature: Members are private in Club Space
  As one of the people of the space
  I want the members, the children first of all, to be seen only by the people who should see them
  So that what is private stays private

  The example content of the template has a profile for "Leo Carter".

  Scenario: A parent whose account no profile lists sees no member
    Given I am a logged in user with the "Club parent" user
     When I go to "/club/members"
     Then I should see "No members to show"
      And I should not see "Leo Carter"
     When I go to "/leo-carter"
     Then I should not see "inhaler"
     When I go to "/club/bookings"
     Then I should not see "Leo Carter"

  Scenario: A coach sees the members
    Given I am a logged in user with the "Coach" user
     When I go to "/club/members"
     Then I should see "Leo Carter"
