from actions import add, greet

if __name__ == "__main__":
    result = add(5, 7)
    print("Result of addition:", result)

    message = greet("Docker User")
    print(message)
