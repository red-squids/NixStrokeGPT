StrokeGPT Handy Controller

Welcome to StrokeGPT! This is a simple guide to help you set up your own private, voice-enabled AI companion for The Handy.

Supports Linux and Windows.

## What Does It Do?

* AI-Controlled Fun: Chat with an AI that controls your Handy's movements in real-time.
* Fully Customizable Persona: Change the AI's name, personality, and even their profile picture to create your perfect partner.
* Interactive Modes: Go beyond simple chat with advanced, interactive modes for Edging, Milking, and Auto-play. You can even influence the AI's patterns mid-session with chat messages!
* It Remembers You: The AI learns your preferences and remembers details from past chats.
* Internet-Connected for Control & Voice: The app requires an internet connection to send commands to The Handy's servers. If you enable voice, it also connects to the ElevenLabs API. Your AI model (Ollama) still runs 100% locally on your computer.
* Hidden Easter Eggs: A few secrets are tucked away.
* Built-in Safety: The app includes safety limiters to ensure movements always stay within your comfortable range.

## How to Get Started (easier than it looks!)

### Step 1: Install Prerequisites

You need one program to run the app.

**Python:**
* Linux: install Python 3.11+ via your package manager, or download it from the official Python website.
* Windows: download the latest version from the official Python website. During installation, you **must check the box** that says "Add Python to PATH."

**Ollama (The AI's "Brain"):**
* If you are not using Docker, install Ollama from the official website.
* If you are using the bundled Docker image, you do not need to install Ollama on the host machine.
* After installing Ollama, start the Ollama server in a terminal before running StrokeGPT:
    ```
    ollama serve
    ```
* Optionally, pull the model first so it is available immediately:
    ```
    ollama pull llama3:8b-instruct-q4_K_M
    ```
* This will take a few minutes because the model is large. Keep the Ollama server terminal open while StrokeGPT is running.

### Step 2: Download & Install StrokeGPT

* Download the Project: Go to the project's GitHub page and click the green `<> Code` button, then select "Download ZIP".
* Unzip the file into a folder you can easily access, like your Desktop.
* Install Required Libraries:
    * Open a terminal in the project folder.
    * Run this command:
        ```
        python3 -m pip install -r requirements.txt
        ```
    * On Windows, if `python3` is not available, use:
        ```
        python -m pip install -r requirements.txt
        ```

### Step 3: Run the App!

* Start the Server:
    * In the same terminal (still in your project folder), run this command:
        ```
        python3 app.py
        ```
    * On Windows, if `python3` is not available, use:
        ```
        python app.py
        ```
    * The server is working when you see a message ending in `Running on http://127.0.0.1:5000`[cite: 88]. Keep this terminal window open.
* Open in Browser:
    * Open your web browser and go to the following address:
        http://127.0.0.1:5000
* The splash screen will appear. Press Enter to begin the on-screen setup guide. Enjoy! 

### Docker Usage

* This Docker image now installs Ollama inside the container and starts the Ollama server automatically, so you do not need Ollama installed on the host.
* The app auto-detects Ollama endpoints, so the default host URL is sufficient.

* Build the image from the repository root:
    ```
    docker build -t nixi-strokegpt .
    ```
* Run the container:
    ```
    docker run --rm -p 5000:5000 nixi-strokegpt
    ```
* To persist downloaded models between container runs (recommended to avoid re-downloading), mount a volume:
    ```
    docker run --rm -p 5000:5000 -v $(pwd)/models:/app/models nixi-strokegpt
    ```
* The app will start on port `5000`, and the internal Ollama server will be available at `http://127.0.0.1:11434/api/chat` inside the container.

If you want to disable the built-in Ollama and use an external LLM endpoint instead, run:
    ```
    docker run --rm -p 5000:5000 -e OLLAMA_MODEL= -e LLM_URL=http://host.docker.internal:11434/api/chat nixi-strokegpt
    ```

*A Quick Note on Speed

Don't be fooled by the 0-100 scale! The Handy is a powerful device. For many people, a Max Speed setting between 10 and 25 is more than intense enough. It's highly recommended to start low and find what works for you.

* Enjoying StrokeGPT?
This app is a passion project and is completely free. If you're having fun and want to support future development, consider buying me a coffee!

https://ko-fi.com/strokegpt