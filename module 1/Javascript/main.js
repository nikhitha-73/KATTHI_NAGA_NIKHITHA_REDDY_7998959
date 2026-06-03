console.log("Welcome to portal");
window.onload = function () {
    alert("Page loaded");
};
const e1 = { name: "Music Fest", date: "2026-06-10", category: "music", seats: 5 };
const e2 = { name: "Football Match", date: "2026-06-15", category: "sports", seats: 3 };
let events = [e1, e2];
Object.entries(e1).forEach(function (item) {
    console.log(item[0], item[1]);
});
class Event {
    constructor(name, date, category, seats) {
        this.name = name;
        this.date = date;
        this.category = category;
        this.seats = seats;
    }
    checkAvailability() {
        return this.seats > 0;
    }
}
function registerUser(eventName) {
    try {
        let event = events.find(function (x) {
            return x.name === eventName;
        });
        if (!event || event.seats <= 0) {
            throw "No seats";
        }
        event.seats--;
        showEvents();
    } catch (e) {
        alert(e);
    }
}
function counter() {
    let count = 0;
    return function () {
        count++;
        console.log("Count:", count);
    };
}
let countFun = counter();
events.push(new Event("Dance Show", "2026-06-20", "music", 4));
let names = events.map(function (x) {
    return "Event: " + x.name;
});
console.log(names);
let { name, date } = e1;
console.log(name, date);
let copy = [...events];
function showEvents(list = events) {
    let div = document.getElementById("events");
    div.innerHTML = "";
    list.forEach(function (x) {
        if (new Date(x.date) < new Date() || x.seats <= 0) return;
        let card = document.createElement("div");
        card.className = "card";
        card.innerHTML =
            "<h3>" + x.name + "</h3>" +
            "<p>" + x.date + "</p>" +
            "<p>Seats: " + x.seats + "</p>" +
            "<button onclick=\"registerUser('" + x.name + "')\">Register</button>";
        div.appendChild(card);
    });
}
document.getElementById("filter").onchange = function () {
    let val = this.value;
    if (val === "all") {
        showEvents();
    } else {
        let filtered = events.filter(function (x) {
            return x.category === val;
        });
        showEvents(filtered);
    }
};
document.getElementById("search").addEventListener("keydown", function () {
    let text = this.value.toLowerCase();
    let filtered = events.filter(function (x) {
        return x.name.toLowerCase().includes(text);
    });
    showEvents(filtered);
});
document.getElementById("form").addEventListener("submit", function (e) {
    e.preventDefault();
    let name = this.elements["name"].value;
    let email = this.elements["email"].value;
    let event = this.elements["event"].value;
    if (!name || !email) {
        alert("Fill all fields");
        return;
    }
    console.log("Form data:", name, email, event);
    setTimeout(function () {
        fetch("https://jsonplaceholder.typicode.com/posts", {
            method: "POST",
            body: JSON.stringify({ name, email, event }),
            headers: { "Content-Type": "application/json" }
        })
        .then(function () {
            alert("Success");
        })
        .catch(function () {
            alert("Error");
        });
    }, 2000);
});
async function loadData() {
    try {
        let res = await fetch("https://jsonplaceholder.typicode.com/posts");
        let data = await res.json();
        console.log(data);
    } catch (e) {
        console.log(e);
    }
}
console.log("App started");
$("#events").hide().fadeIn(1000);
$("#form button").click(function () {
    console.log("jQuery working");
});
showEvents();