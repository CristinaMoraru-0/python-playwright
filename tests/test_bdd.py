from pytest_bdd import scenarios

from bdd.steps.bdd_steps import *  # noqa: F401,F403


scenarios(
    "../bdd/features/bdd.feature",
    "../bdd/features/login_chatby.feature",
    "../bdd/features/chatby_profile.feature",
    "../bdd/features/chatby_quick_setup.feature",
    "../bdd/features/chatby_template_validation.feature",
    "../bdd/features/nopcommerce_registration.feature",
)
