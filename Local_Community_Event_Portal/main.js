
const events = [
  { id: 1, title: 'Neighborhood Workshop', category: 'workshop', date: '2026-07-10', seats: 12, location: 'Community Hall', fee: 20 },
  { id: 2, title: 'City Meet & Greet', category: 'meetup', date: '2026-07-18', seats: 8, location: 'Central Park', fee: 10 },
  { id: 3, title: 'Local Leaders Conference', category: 'conference', date: '2026-08-01', seats: 5, location: 'City Center', fee: 35 },
  { id: 4, title: 'Summer Social', category: 'social', date: '2026-08-09', seats: 20, location: 'River Plaza', fee: 15 }
];

let isFormDirty = false;

class CommunityEvent {
  constructor({ id, title, category, date, seats, location, fee }) {
    this.id = id;
    this.title = title;
    this.category = category;
    this.date = date;
    this.seats = seats;
    this.location = location;
    this.fee = fee;
  }

  checkAvailability() {
    return this.seats > 0;
  }
}

function createRegistrationTracker(category) {
  let registrationCount = 0;
  return {
    register() {
      registrationCount += 1;
      return registrationCount;
    },
    getCount() {
      return registrationCount;
    },
    category
  };
}

const workshopTracker = createRegistrationTracker('workshop');

function initPortal() {
//   alert('Welcome to the Community Portal!');
  loadPreferredEventType();
  renderEvents(events);
  document.getElementById('registrationForm').addEventListener('input', () => {
    isFormDirty = true;
  });
  loadEventData();
}

function showMessage(message, isError) {
  const output = document.getElementById('formMessage');
  output.textContent = message;
  output.style.color = isError ? '#d64545' : '#1e4d7b';
}

function renderEvents(list) {
  const container = document.getElementById('eventList');
  container.innerHTML = '';

  const availableEvents = list.filter(event => event.seats > 0);

  availableEvents.forEach(eventData => {
    const eventObj = new CommunityEvent(eventData);
    const card = document.createElement('article');
    card.className = 'eventCard';

    const title = document.createElement('h3');
    title.textContent = eventObj.title;
    card.appendChild(title);

    const category = document.createElement('p');
    category.textContent = `Category: ${eventObj.category}`;
    card.appendChild(category);

    const when = document.createElement('p');
    when.textContent = `Date: ${eventObj.date}`;
    card.appendChild(when);

    const where = document.createElement('p');
    where.textContent = `Location: ${eventObj.location}`;
    card.appendChild(where);

    const seats = document.createElement('p');
    seats.textContent = `Seats available: ${eventObj.seats}`;
    card.appendChild(seats);

    const fee = document.createElement('p');
    fee.textContent = `Fee: Rs.${eventObj.fee}`;
    card.appendChild(fee);

    const button = document.createElement('button');
    button.textContent = 'Register Now';
    button.onclick = () => {
      if (!eventObj.checkAvailability()) {
        showMessage('Sorry, this event is full.', true);
        return;
      }
      showMessage(`You selected ${eventObj.title}. Please complete the registration form.`, false);
      document.getElementById('eventType').value = eventObj.category;
      updateEventFee();
    };
    card.appendChild(button);

    container.appendChild(card);
  });
}

function validatePhone() {
  const phoneInput = document.getElementById('phoneNumber');
  const pattern = /^\d+$/;
  if (!pattern.test(phoneInput.value)) {
    showMessage('Please enter a valid phone number.', true);
    phoneInput.style.borderColor = '#d64545';
  } else {
    showMessage('Phone number looks good.', false);
    phoneInput.style.borderColor = '#68a26d';
  }
}

function updateEventFee() {
  const eventType = document.getElementById('eventType').value;
  const feeMessage = document.getElementById('feeMessage');
  const feeMap = { workshop: 20, meetup: 10, conference: 35, social: 15 };
  feeMessage.textContent = `Event fee: Rs.${feeMap[eventType]}`;
  savePreferredEventType(eventType);
}

function submitRegistration() {
  try {
    const name = document.getElementById('fullName').value.trim();
    const email = document.getElementById('emailAddress').value.trim();
    const selectedEvent = document.getElementById('eventType').value;
    const comments = document.getElementById('comments').value.trim();

    if (!name || !email || !selectedEvent || comments.length === 0) {
      throw new Error('Please complete every required field before submitting.');
    }

    const output = document.getElementById('formMessage');
    output.textContent = `Thanks ${name}! Your registration for a ${selectedEvent} event is confirmed.`;
    isFormDirty = false;
    workshopTracker.register();
    showMessage(`Registration complete. Total workshop registrations: ${workshopTracker.getCount()}.`, false);
  } catch (error) {
    showMessage(error.message, true);
  }
}

function trackFeedbackChars() {
  const textarea = document.getElementById('comments');
  const count = textarea.value.length;
  const counter = document.getElementById('charCount');
  counter.textContent = `${count} / 250 characters`;
}

function enlargeEventImage(imageElement) {
  imageElement.style.transform = 'scale(1.08)';
  imageElement.style.transition = 'transform 0.3s ease';
  setTimeout(() => {
    imageElement.style.transform = 'scale(1)';
  }, 1000);
}

// function toggleVideoReady() {
//   const status = document.getElementById('videoStatus');
//   status.textContent = 'Video ready to play! Click play when you are ready.';
// }

function savePreferredEventType(value) {
  localStorage.setItem('preferredEventType', value);
  sessionStorage.setItem('lastSelectedEventType', value);
}

function loadPreferredEventType() {
  const preferredType = localStorage.getItem('preferredEventType');
  if (preferredType) {
    document.getElementById('eventType').value = preferredType;
    updateEventFee();
    showMessage(`Loaded your preferred event type: ${preferredType}`, false);
  }
}

function clearPreferences() {
  localStorage.removeItem('preferredEventType');
  sessionStorage.removeItem('lastSelectedEventType');
  document.getElementById('eventType').value = 'workshop';
  updateEventFee();
  showMessage('Preferences cleared.', false);
}

function findNearbyEvents() {
  const output = document.getElementById('locationOutput');
  output.textContent = 'Finding your location...';

  if (!navigator.geolocation) {
    output.textContent = 'Geolocation is not supported by your browser.';
    return;
  }

  const options = {
    enableHighAccuracy: true,
    timeout: 10000,
    maximumAge: 0
  };

  navigator.geolocation.getCurrentPosition(
    position => {
      const { latitude, longitude } = position.coords;
      output.textContent = `Coordinates found: Latitude ${latitude.toFixed(4)}, Longitude ${longitude.toFixed(4)}.`;
    },
    err => {
      output.textContent = `Unable to get location: ${err.message}`;
    },
    options
  );
}

function loadEventData() {
  const eventList = document.getElementById('eventList');
  eventList.innerHTML = '<p>Loading events...</p>';

  fetchMockEvents()
    .then(remoteEvents => {
      renderEvents(remoteEvents);
      console.log('Remote events loaded:', remoteEvents);
    })
    .catch(error => {
      eventList.innerHTML = '<p>Unable to load event data.</p>';
      console.error('Fetch error:', error);
    });
}

function fetchMockEvents() {
  return new Promise((resolve, reject) => {
    setTimeout(() => {
      if (Math.random() < 0.05) {
        reject(new Error('Simulated network failure'));
        return;
      }

      resolve(events.map(eventData => new CommunityEvent(eventData)));
    }, 600);
  });
}

window.addEventListener('beforeunload', event => {
  if (isFormDirty) {
    event.preventDefault();
    event.returnValue = '';
  }
});

window.addEventListener('DOMContentLoaded', initPortal);
