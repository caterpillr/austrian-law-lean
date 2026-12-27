import AustrianLawLean.SchUG.Aufsteigen
import AustrianLawLean.SchUG.Widerspruch
import AustrianLawLean.SchPflG.Schulpflicht
import AustrianLawLean.APflG.Ausbildungspflicht

/-!
# Fragen: Schule

Beispielfragen an die Module von AP 10 (Schulunterrichtsgesetz, Schulpflichtgesetz,
Ausbildungspflichtgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Schule

/-! ## Aufsteigen -/

open SchUG.Aufsteigen in
/-- **Frage:** Mein Sohn hat im Jahreszeugnis der 2. Klasse einer AHS (Unterstufe, ohne Leistungsniveaus) in Mathematik ein „Nicht
    genügend“, sonst nur positive Noten. Im Vorjahr hatte er in Mathematik kein „Nicht genügend“,
    Mathematik gibt es auch im nächsten Jahr, und die Klassenkonferenz stellt fest, dass er im
    nächsten Jahr mithalten kann. Darf er aufsteigen?
    **Antwort:** Ja, nach § 25 Abs 2 SchUG; ohne diese Feststellung der Klassenkonferenz wäre er
    nicht berechtigt. -/
theorem ein_nicht_genuegend_aufsteigen :
    (aufsteigen { form := .sekundar, sonderfall := .keiner }
      [pg "Deutsch" .gut, pg "Mathematik" .nichtGenuegend, pg "Englisch" .genuegend] true).berechtigt?
      = some true ∧
    (aufsteigen { form := .sekundar, sonderfall := .keiner }
      [pg "Deutsch" .gut, pg "Mathematik" .nichtGenuegend, pg "Englisch" .genuegend] false).berechtigt?
      = some false := by
  decide

/-! ## Schulpflicht -/

open SchPflG APflG in
/-- **Frage:** Meine Tochter ist am 15. März 2011 geboren. Ist sie am 1. Oktober 2026 noch
    schulpflichtig?
    **Antwort:** Nein, die Schulpflicht dauert neun Schuljahre und endete am 1. September 2026
    (sie begann am 1. September 2017); sie ist aber bis zum 18. Geburtstag ausbildungspflichtig. -/
theorem tochter_2011_nicht_mehr_schulpflichtig :
    Schulpflicht.schulpflichtig ⟨2011, 3, 15⟩ ⟨2026, 10, 1⟩ = false ∧
    Ausbildungspflicht.ausbildungspflichtig ⟨2011, 3, 15⟩ ⟨2026, 10, 1⟩ {} = true := by
  decide

/-! ## Häuslicher Unterricht -/

open SchPflG.Schulpflicht in
/-- **Frage:** Wir wollen unseren Sohn zu Hause unterrichten und haben das drei Tage nach Ende des
    Unterrichtsjahres (also drei Tage nach Beginn der Sommerferien) der Bildungsdirektion angezeigt.
    Der Unterricht ist gleichwertig, und es spricht sonst nichts dagegen. Erfüllt er so die
    Schulpflicht?
    **Antwort:** Ja, nach § 11 Abs 2 und 3 SchPflG, solange keiner der Untersagungsgründe des Abs 6
    eintritt. Die Frist läuft bis eine Woche nach dem Ende des Unterrichtsjahres, nicht des
    Schuljahres (das erst mit dem Beginn des nächsten Schuljahres am ersten oder zweiten Montag im
    September endet, § 2 Abs 1 SchZG); Anfang September wäre es zu spät. -/
theorem haeuslicher_unterricht_erfuellt :
    haeuslichLage { anzeigeTage := some 3 } = .erfuellt := by
  decide

open SchPflG.Schulpflicht in
/-- **Frage:** Unser Sohn wird zu Hause unterrichtet. Er hat im Juni die Prüfung an der Schule nicht
    bestanden, der Nachweis des zureichenden Erfolges fehlt also am Jahresende. Bleibt es beim
    häuslichen Unterricht?
    **Antwort:** Nein, die Bildungsdirektion hat die Teilnahme zu untersagen (§ 11 Abs 6 Z 6 SchPflG),
    und er muss die Schulpflicht an einer Schule erfüllen. -/
theorem haeuslich_ohne_nachweis_untersagt :
    haeuslichLage { anzeigeTage := some 3, nachweisFehlt := true } = .zuUntersagen := by
  decide

/-! ## Fernbleiben -/

open SchPflG.Schulpflicht in
/-- **Frage:** Darf unser zehnjähriger Sohn in der letzten Woche vor den Sommerferien (fünf Schultage)
    auf Urlaub fahren, ohne dass jemand an der Schule zustimmt?
    **Antwort:** Nein, Urlaub ist kein Rechtfertigungsgrund; erlaubt ist es nur mit Erlaubnis des
    Schulleiters (§ 9 Abs 6 SchPflG, aus begründetem Anlass, bis zu einer Woche), nicht schon des
    Klassenvorstands. -/
theorem urlaub_vor_den_ferien :
    zulaessig { schultage := 5 } = false ∧
    zulaessig { schultage := 5, erlaubnis := some .klassenvorstand } = false ∧
    zulaessig { schultage := 5, erlaubnis := some .schulleiter } = true := by
  decide

/-! ## Widerspruch -/

open SchUG.Widerspruch in
/-- **Frage:** Die Klassenkonferenz hat in Österreich entschieden, dass mein Kind nicht aufsteigen darf. Ich schicke am
    sechsten Tag danach einen schriftlichen Widerspruch an die Schule. Ist er rechtzeitig?
    **Antwort:** Nein, meistens nicht: Sie haben fünf Tage ab der Verkündung oder Zustellung (§ 71 SchUG). Nur wenn der fünfte
    Tag ein Samstag, Sonntag oder Feiertag ist, reicht noch der nächste Werktag (§ 74 SchUG). Der Widerspruch muss schriftlich an
    die Schule gehen, eine E-Mail genügt nicht. -/
theorem widerspruch_am_sechsten_tag :
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 15⟩, true, false, true⟩ = .verfristet ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 14⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 8⟩, ⟨2026, 9, 14⟩, true, false, true⟩ = .zulaessig ∧
    zulaessigkeit .nichtAufsteigenKonferenz ⟨⟨2026, 9, 9⟩, ⟨2026, 9, 10⟩, true, true, true⟩ = .formfehler := by
  decide +kernel

end AustrianLawLean.Fragen.Schule
