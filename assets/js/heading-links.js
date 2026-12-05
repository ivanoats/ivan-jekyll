for (const heading of document.querySelectorAll('.prose :is(h1,h2,h3,h4,h5,h6)[id]')) {
  const link = document.createElement('a');
  link.className = 'heading-link';
  link.href = `#${encodeURIComponent(heading.id)}`;
  link.setAttribute('aria-label', `Permalink to ${heading.textContent.trim()}`);
  const icon = document.createElement('span');
  icon.className = 'fas fa-link';
  icon.setAttribute('aria-hidden', 'true');
  link.append(icon);
  heading.append(' ', link);
}
