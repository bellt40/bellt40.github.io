<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Google Drive Scavenger Hunt</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap');
        body {
            font-family: 'Inter', sans-serif;
        }
        .task-card {
            transition: all 0.3s ease-in-out;
        }
        .task-content {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.5s ease-in-out, padding 0.5s ease-in-out;
        }
        .task-content.open {
            max-height: 500px;
            padding-top: 1rem;
            padding-bottom: 1.5rem;
        }
        .task-header.completed {
            background-color: #f0fdf4;
        }
        .task-header.completed .task-title {
            text-decoration: line-through;
            color: #6b7280;
        }
        .progress-bar-fill {
            transition: width 0.5s ease-in-out;
        }
        #completion-message {
            transition: opacity 0.5s ease-in-out, transform 0.5s ease-in-out;
        }
    </style>
    <!-- Chosen Palette: Calm Harmony -->
    <!-- Application Structure Plan: A single-page, interactive checklist designed as a vertical quest log. The core structure is a series of collapsible accordion sections for each clue, preventing information overload. A dynamic progress bar at the top provides immediate feedback and gamifies the learning process. A final congratulatory message appears upon completion. This task-oriented, sequential structure is ideal for a tutorial, turning a static document into an engaging, step-by-step guide that fosters a sense of accomplishment and makes learning more effective and user-friendly. -->
    <!-- Visualization & Content Choices: The source report is a procedural guide. Goal: Instruct & Track Progress. Presentation Method: The primary presentation is structured HTML text within interactive accordion cards. Icons (Unicode) provide quick visual cues for each task type. A dynamic progress bar (HTML/CSS/JS) visualizes completion. Interaction: Users click to expand/collapse clues and use checkboxes to mark tasks as complete, which updates the UI and progress bar. Justification: This interactive checklist model is superior to static text for tutorials. It breaks down information into manageable chunks, and the real-time feedback from the progress bar is motivating. This design supports the learning process by making it active rather than passive. Library/Method: Vanilla JS for all interactivity. NO SVG/Mermaid used. -->
    <!-- CONFIRMATION: NO SVG graphics used. NO Mermaid JS used. -->
</head>
<body class="bg-gray-50 text-gray-800">

    <div class="container mx-auto max-w-3xl px-4 py-8 md:py-12">

        <header class="text-center mb-8">
            <h1 class="text-4xl md:text-5xl font-bold text-blue-600">Google Drive Scavenger Hunt</h1>
            <p class="mt-4 text-lg text-gray-600">Your mission: Become a Google Drive expert! Complete the tasks below to learn the essentials of file management and collaboration.</p>
        </header>

        <div class="bg-white rounded-xl shadow-md p-6 mb-8">
            <h2 class="text-lg font-semibold mb-3">Your Progress</h2>
            <div class="flex items-center gap-4">
                <div class="w-full bg-gray-200 rounded-full h-4">
                    <div id="progress-bar" class="bg-blue-500 h-4 rounded-full progress-bar-fill" style="width: 0%;"></div>
                </div>
                <span id="progress-text" class="font-semibold text-gray-700 w-28 text-right">0 of 6</span>
            </div>
        </div>

        <main id="task-list" class="space-y-4">
            <!-- Task 1 -->
            <div class="task-card bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="task-header p-5 flex justify-between items-center cursor-pointer hover:bg-gray-50">
                    <div class="flex items-center">
                        <span class="text-2xl mr-4">📄</span>
                        <h3 class="task-title text-xl font-semibold">Clue 1: The New Beginning</h3>
                    </div>
                    <input type="checkbox" class="task-checkbox h-6 w-6 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
                </div>
                <div class="task-content px-5">
                    <p class="text-gray-600 mb-4">Your first task is to create a new file. This is the starting point for all your work in Google Drive.</p>
                    <ol class="list-decimal list-inside space-y-2 text-gray-700">
                        <li>Go to your Google Drive homepage.</li>
                        <li>Find and click the big "<strong>+ New</strong>" button, usually located in the top-left corner.</li>
                        <li>Select "<strong>Google Docs</strong>" to create a new document.</li>
                        <li>Name the document "My Scavenger Hunt" by clicking on "Untitled document" at the top of the page.</li>
                    </ol>
                </div>
            </div>

            <!-- Task 2 -->
            <div class="task-card bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="task-header p-5 flex justify-between items-center cursor-pointer hover:bg-gray-50">
                    <div class="flex items-center">
                        <span class="text-2xl mr-4">🤝</span>
                        <h3 class="task-title text-xl font-semibold">Clue 2: The Social Butterfly</h3>
                    </div>
                    <input type="checkbox" class="task-checkbox h-6 w-6 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
                </div>
                <div class="task-content px-5">
                    <p class="text-gray-600 mb-4">Collaboration is at the heart of Google Drive. Now, you'll learn how to share your work with others.</p>
                    <ol class="list-decimal list-inside space-y-2 text-gray-700">
                        <li>With your "My Scavenger Hunt" document open, find and click the "<strong>Share</strong>" button in the top-right corner.</li>
                        <li>A new window will appear. In the "Add people and groups" field, type in a placeholder email address like <code>colleague@example.com</code>.</li>
                        <li>Choose the permission level you would like them to have (e.g., "Viewer," "Commenter," or "Editor").</li>
                        <li>Click "<strong>Done</strong>" or "<strong>Send</strong>" to close the window.</li>
                    </ol>
                </div>
            </div>

            <!-- Task 3 -->
            <div class="task-card bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="task-header p-5 flex justify-between items-center cursor-pointer hover:bg-gray-50">
                    <div class="flex items-center">
                        <span class="text-2xl mr-4">📁</span>
                        <h3 class="task-title text-xl font-semibold">Clue 3: The Organizer</h3>
                    </div>
                    <input type="checkbox" class="task-checkbox h-6 w-6 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
                </div>
                <div class="task-content px-5">
                    <p class="text-gray-600 mb-4">Your files can get messy without a proper system. Let's practice organizing.</p>
                    <ol class="list-decimal list-inside space-y-2 text-gray-700">
                        <li>Go back to your Google Drive homepage.</li>
                        <li>Locate the "My Scavenger Hunt" document you just created.</li>
                        <li>Right-click on the document and select "<strong>Move to</strong>."</li>
                        <li>In the pop-up window, click the "<strong>+ New folder</strong>" icon in the bottom-left.</li>
                        <li>Name the new folder "Scavenger Hunt Files" and click the checkmark to create it.</li>
                        <li>Click "<strong>Move</strong>" to place your document in the new folder.</li>
                    </ol>
                </div>
            </div>

            <!-- Task 4 -->
            <div class="task-card bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="task-header p-5 flex justify-between items-center cursor-pointer hover:bg-gray-50">
                    <div class="flex items-center">
                        <span class="text-2xl mr-4">⭐</span>
                        <h3 class="task-title text-xl font-semibold">Clue 4: The Star Catcher</h3>
                    </div>
                    <input type="checkbox" class="task-checkbox h-6 w-6 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
                </div>
                <div class="task-content px-5">
                    <p class="text-gray-600 mb-4">For important files you need to access quickly, you can "star" them.</p>
                    <ol class="list-decimal list-inside space-y-2 text-gray-700">
                        <li>Go into your new "Scavenger Hunt Files" folder and find your document.</li>
                        <li>Right-click on the "My Scavenger Hunt" document.</li>
                        <li>Select "<strong>Organize</strong>" and then "<strong>Add to Starred</strong>".</li>
                        <li>Now, look at the menu on the left side of your screen and click "<strong>Starred</strong>." You should see your document there!</li>
                    </ol>
                </div>
            </div>
            
            <!-- Task 5 -->
            <div class="task-card bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="task-header p-5 flex justify-between items-center cursor-pointer hover:bg-gray-50">
                    <div class="flex items-center">
                        <span class="text-2xl mr-4">🕵️</span>
                        <h3 class="task-title text-xl font-semibold">Clue 5: The File Detective</h3>
                    </div>
                    <input type="checkbox" class="task-checkbox h-6 w-6 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
                </div>
                <div class="task-content px-5">
                    <p class="text-gray-600 mb-4">Sometimes you need to know who made changes to a file and when. Time to put on your detective hat.</p>
                     <ol class="list-decimal list-inside space-y-2 text-gray-700">
                        <li>Go back to your "Scavenger Hunt Files" folder.</li>
                        <li>Click once on the "My Scavenger Hunt" document to select it.</li>
                        <li>Look for the small "<strong>i</strong>" icon (for <strong>Details</strong>) in the top-right toolbar and click it.</li>
                        <li>A panel on the right will open. Click the "<strong>Activity</strong>" tab to see a history of all the changes made to the document.</li>
                    </ol>
                </div>
            </div>

            <!-- Task 6 -->
            <div class="task-card bg-white rounded-xl shadow-sm overflow-hidden">
                <div class="task-header p-5 flex justify-between items-center cursor-pointer hover:bg-gray-50">
                    <div class="flex items-center">
                        <span class="text-2xl mr-4">♻️</span>
                        <h3 class="task-title text-xl font-semibold">Clue 6: The Rescuer</h3>
                    </div>
                    <input type="checkbox" class="task-checkbox h-6 w-6 rounded border-gray-300 text-blue-600 focus:ring-blue-500">
                </div>
                <div class="task-content px-5">
                    <p class="text-gray-600 mb-4">Uh oh! You've accidentally deleted a file. Don't worry, a true Drive expert knows how to rescue it.</p>
                    <ol class="list-decimal list-inside space-y-2 text-gray-700">
                        <li>Right-click on your "My Scavenger Hunt" document and select "<strong>Remove</strong>."</li>
                        <li>Look at the menu on the left side of your screen and click "<strong>Trash</strong>."</li>
                        <li>Right-click on the "My Scavenger Hunt" document inside the Trash.</li>
                        <li>Select "<strong>Restore</strong>."</li>
                        <li>Go back to your "Scavenger Hunt Files" folder. Your document should be safely back where it belongs!</li>
                    </ol>
                </div>
            </div>
        </main>

        <footer id="completion-message" class="text-center mt-10 bg-green-100 border-2 border-dashed border-green-400 rounded-xl p-8 opacity-0 -translate-y-4">
            <span class="text-5xl">🎉</span>
            <h2 class="text-3xl font-bold text-green-800 mt-4">Congratulations!</h2>
            <p class="text-green-700 mt-2 text-lg">You've completed the scavenger hunt and mastered the basics of Google Drive. You're now ready to organize, collaborate, and manage your files like a pro!</p>
        </footer>

    </div>

    <script>
        document.addEventListener('DOMContentLoaded', () => {
            const taskHeaders = document.querySelectorAll('.task-header');
            const taskCheckboxes = document.querySelectorAll('.task-checkbox');
            const progressBar = document.getElementById('progress-bar');
            const progressText = document.getElementById('progress-text');
            const completionMessage = document.getElementById('completion-message');
            const totalTasks = taskCheckboxes.length;

            const updateProgress = () => {
                const checkedTasks = document.querySelectorAll('.task-checkbox:checked').length;
                const percentage = totalTasks > 0 ? (checkedTasks / totalTasks) * 100 : 0;
                
                progressBar.style.width = `${percentage}%`;
                progressText.textContent = `${checkedTasks} of ${totalTasks}`;

                if (checkedTasks === totalTasks) {
                    completionMessage.classList.remove('opacity-0', '-translate-y-4');
                } else {
                    completionMessage.classList.add('opacity-0', '-translate-y-4');
                }
            };

            taskHeaders.forEach(header => {
                header.addEventListener('click', (e) => {
                    if (e.target.type === 'checkbox') return;
                    
                    const content = header.nextElementSibling;
                    content.classList.toggle('open');
                });
            });

            taskCheckboxes.forEach(checkbox => {
                checkbox.addEventListener('change', () => {
                    const header = checkbox.closest('.task-header');
                    if (checkbox.checked) {
                        header.classList.add('completed');
                    } else {
                        header.classList.remove('completed');
                    }
                    updateProgress();
                });
            });

            updateProgress();
        });
    </script>
</body>
</html>
