package com.ilcarro.stepDefinitions;

import com.ilcarro.pages.HomePage;
import io.cucumber.java.en.And;
import io.cucumber.java.en.Given;
import io.cucumber.java.en.Then;
import io.cucumber.java.en.When;

import static com.ilcarro.pages.BasePage.driver;

public class HomePageSteps {

    @Given("User launches chrome browser")
    public void launch_chrome_browser() {
        new HomePage(driver).launchBrowser();
    }

    @When("User opens ilcarro home page")
    public void open_homePage() {
        new HomePage(driver).openUrl();
    }

    @Then("User verifies home page title is displayed")
    public void verify_homePage_title() {
        new HomePage(driver).isHomePageTitleDisplayed();
    }

    @And("User quites browser")

    public void quite_browser() {
        new HomePage(driver).quiteBrowser();
    }
}
