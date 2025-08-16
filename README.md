🍳Zomato for Restaurant
📖 Project Overview

The Restaurant App allows restaurant partners to manage menu and orders. They receive new orders in real time, update their statuses, and maintain dish availability.

🏗 BLoC Architecture Overview

This app uses BLoC pattern to separate UI from business logic.

AuthBloc – Restaurant staff login/logout.

MenuBloc – Manage dishes (add, update, delete).

OrderBloc – Handle order flow (New → Preparing → Ready).

DashboardBloc – Provides daily analytics (total orders, completed, revenue).

Data Flow Example:

Order received → OrderReceivedEvent → OrderBloc → State updated → UI dashboard refreshed.

⚙️ Setup & Run Instructions

Clone the repository

git clone https://github.com/Nishtha-7/restaurant_app.git
cd foodie-restaurant


Install dependencies

flutter pub get

Run the app

flutter run