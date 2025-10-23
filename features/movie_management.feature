Feature: movie management operations

  As a movie buff
  So that I can manage my movie collection
  I want to be able to create and delete movies

Background: movies in database

  Given the following movies exist:
  | title        | rating | director     | release_date |
  | Star Wars    | PG     | George Lucas |   1977-05-25 |
  | Blade Runner | PG     | Ridley Scott |   1982-06-25 |

Scenario: create a new movie
  When I go to the new movie page
  And  I fill in "Title" with "The Matrix"
  And  I select "R" from "Rating"
  And  I fill in "Director" with "The Wachowskis"
  And  I press "Save Changes"
  Then I should be on the home page
  And  I should see "The Matrix was successfully created."

