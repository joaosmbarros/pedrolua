const track = document.querySelector('.carousel-track');
const slides = Array.from(track.children);
let currentIndex = 0;

const goToSlide = (index) => {
  track.style.transform = `translateX(-${index * 100}%)`;
  currentIndex = index;
};

const nextSlide = () => {
  const nextIndex = (currentIndex + 1) % slides.length;
  goToSlide(nextIndex);
};

window.addEventListener('load', () => {
  if (!track || slides.length === 0) return;
  goToSlide(0);
  setInterval(nextSlide, 5000);
});
