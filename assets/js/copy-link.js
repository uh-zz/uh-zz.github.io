// 記事の URL をクリップボードにコピーする（ボタンは JS が動くときだけ表示）
document.querySelectorAll('.copy-link').forEach(function (btn) {
  var msg = btn.nextElementSibling;
  function say(text) {
    msg.textContent = text;
    setTimeout(function () { msg.textContent = ''; }, 2000);
  }
  btn.hidden = false;
  btn.addEventListener('click', function () {
    navigator.clipboard.writeText(btn.dataset.url).then(
      function () { say('コピーしました'); },
      function () { say('コピーできませんでした'); }
    );
  });
});
