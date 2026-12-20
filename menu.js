/* Late's Garage – mobiilin hampurilaisvalikon toiminta (ei riippuvuuksia) */
(function () {
  'use strict';

  function setupMenu() {
    var button = document.querySelector('.menu-btn');
    var nav = document.getElementById('main-nav');
    if (!button || !nav) return;

    function setOpen(open) {
      nav.classList.toggle('active', open);
      button.classList.toggle('active', open);
      button.setAttribute('aria-expanded', open ? 'true' : 'false');
      button.setAttribute('aria-label', open ? 'Sulje valikko' : 'Avaa valikko');
    }

    setOpen(false);

    button.addEventListener('click', function () {
      var open = button.getAttribute('aria-expanded') !== 'true';
      setOpen(open);
      if (open) {
        requestAnimationFrame(function () {
          var top = nav.getBoundingClientRect().top + window.pageYOffset;
          window.scrollTo(0, top);
        });
      }
    });

    nav.addEventListener('click', function (event) {
      var target = event.target;
      if (target && target.closest && target.closest('a')) setOpen(false);
    });

    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && nav.classList.contains('active')) {
        setOpen(false);
        button.focus();
      }
    });

    window.addEventListener('resize', function () {
      if (window.innerWidth > 640) setOpen(false);
    });
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', setupMenu);
  } else {
    setupMenu();
  }
})();
