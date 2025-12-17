import requests


def _main() -> None:
    response = requests.get('https://httpbin.org/get')
    print(f"Status Code: {response.status_code}")
    print(f"Response Body: {response.text}")
    if response.status_code == 200:
        data = response.json()
        print(f"JSON Data: {data}")


if __name__ == "__main__":
    _main()
