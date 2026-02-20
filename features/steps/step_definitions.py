from behave import given, when, then
from src.number_rounding import round_number

@given('a szám értéke "{number:g}"')
def step_given_number(context, number):
    context.number = number

@given('a tizedesjegyek száma "{decimals:d}"')
def step_given_decimals(context, decimals):
    context.decimals = decimals

@when('kerekítem a számot')
def step_when_round_number(context):
    context.result = round_number(context.number, context.decimals)

@then('az eredmény "{expected}" kell legyen')
def step_then_answer(context, expected):
    assert context.result == float(expected), f'Expected {expected}, but got {context.result}'

