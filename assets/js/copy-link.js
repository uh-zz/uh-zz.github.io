// 記事の URL をクリップボードにコピーする（ボタンは JS が動くときだけ表示）
document.querySelectorAll('.copy-link').forEach(function (btn) {
  var label = btn.textContent;
  btn.hidden = false;
  btn.addEventListener('click', function () {
    navigator.clipboard.writeText(btn.dataset.url).then(function () {
      btn.textContent = 'コピーしました';
      setTimeout(function () { btn.textContent = label; }, 2000);
    }, function () {
      btn.textContent = 'コピーできませんでした';
      setTimeout(function () { btn.textContent = label; }, 2000);
    });
  });
});
