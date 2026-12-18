/*
 * Small enhancements for every page. The app works the same without them.
 *
 * 1. Customer pages ask for the mobile number on each form. The number entered
 *    at sign-in is kept for this browser tab only (sessionStorage) and filled in.
 * 2. Messages that ask the user to fix something are styled as errors.
 * 3. Result tables show database column names (mobileNo, data_consumption);
 *    their headers are rewritten as words, number columns are right-aligned,
 *    and midnight times are dropped from dates.
 */
(function () {
    "use strict";

    var KEY = "telecom.mobile";
    var store = null;
    try {
        store = window.sessionStorage;
    } catch (e) {
        store = null;
    }

    function each(selector, fn) {
        Array.prototype.forEach.call(document.querySelectorAll(selector), fn);
    }

    function rememberMobile() {
        if (!store) {
            return;
        }
        var saved = store.getItem(KEY);
        each("input.js-mobile", function (field) {
            if (!field.value && saved) {
                field.value = saved;
            }
            if (field.form) {
                field.form.addEventListener("submit", function () {
                    if (/^0\d{10}$/.test(field.value)) {
                        store.setItem(KEY, field.value);
                    }
                });
            }
        });
        each("[data-sign-out], .topbar-link", function (link) {
            link.addEventListener("click", function () {
                store.removeItem(KEY);
            });
        });
    }

    // Messages come from the server as plain text; the ones that ask for a fix are shown as errors.
    var ERROR = /^(enter |fill in |check |choose |something went wrong|the .+ (could not|is incorrect)|this voucher needs|no cashback)/i;

    function markErrors() {
        each(".msg", function (msg) {
            if (ERROR.test(msg.textContent.trim())) {
                msg.classList.add("msg-error");
            }
        });
    }

    var WORDS = { no: "number", id: "ID", sms: "SMS", url: "URL", nid: "national ID" };

    function words(name) {
        var parts = name.trim().replace(/_/g, " ").replace(/([a-z])([A-Z])/g, "$1 $2").split(/\s+/);
        var text = parts.map(function (w) {
            var key = w.toLowerCase();
            return WORDS[key] || (w === w.toUpperCase() && w.length > 1 ? w : key);
        }).join(" ");
        return text.charAt(0).toUpperCase() + text.slice(1);
    }

    var NUMBER = /^-?(0|[1-9]\d*)([.,]\d+)?$/;
    var MIDNIGHT = /^(\d{1,2}\/\d{1,2}\/\d{4}) 12:00:00 AM$/;

    function tidyTables() {
        each(".table-wrap table", function (table) {
            var rows = table.rows;
            if (!rows.length || rows[0].cells[0].tagName !== "TH") {
                return;
            }
            Array.prototype.forEach.call(rows[0].cells, function (th, col) {
                th.textContent = words(th.textContent);
                var numeric = rows.length > 1;
                for (var r = 1; r < rows.length; r++) {
                    var cell = rows[r].cells[col];
                    if (!cell) {
                        continue;
                    }
                    var value = cell.textContent.trim();
                    var date = MIDNIGHT.exec(value);
                    if (date) {
                        cell.textContent = date[1];
                        value = date[1];
                    }
                    if (value && value !== "\u00a0" && !NUMBER.test(value)) {
                        numeric = false;
                    }
                }
                if (numeric) {
                    for (var i = 0; i < rows.length; i++) {
                        if (rows[i].cells[col]) {
                            rows[i].cells[col].classList.add("num");
                        }
                    }
                }
            });
        });
    }

    function start() {
        rememberMobile();
        markErrors();
        tidyTables();
    }

    if (document.readyState === "loading") {
        document.addEventListener("DOMContentLoaded", start);
    } else {
        start();
    }
})();
