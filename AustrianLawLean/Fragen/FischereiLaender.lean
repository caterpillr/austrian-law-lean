import AustrianLawLean.KtnFischG.Fischkarte
import AustrianLawLean.SbgFischG.Fischkarte
import AustrianLawLean.TirFischG.Fischkarte
import AustrianLawLean.VbgFischG.Fischkarte
import AustrianLawLean.WrFischG.Fischkarte

/-!
# Fragen: Fischen in fünf Bundesländern

Beispielfragen an die Module `KtnFischG`, `SbgFischG`, `TirFischG`, `VbgFischG` und `WrFischG`. Die Antworten gelten
im Modell (siehe Dateiköpfe der Module): Schonzeiten und Mindestmaße stehen in den Verordnungen und sind nicht
modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiLaender

/-! ## Kärnten -/

open AustrianLawLean.KtnFischG in
/-- **Frage:** Mein Sohn ist 12 Jahre alt und möchte in Kärnten mit Erlaubnisschein fischen. Darf er ohne eigene
Jahresfischerkarte fischen? **Antwort:** Nein. Ab 10 Jahren braucht ein Kind nach § 25 Abs 2a eine eigene gültige
Karte (oder Gastkarte) zusammen mit Erlaubnisschein und Aufsicht. Die Karte bekommt er nach § 27 lit b nur, wenn
ich als gesetzlicher Vertreter zustimme. -/
theorem frage_kaernten_zwoelf_ohne_karte :
    aufsichtsFischenZulaessig 12 true true true false = some false ∧
    kartePruefung 12 false = .verweigert ∧
    kartePruefung 12 true = .nichtVerweigert := by
  decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Mein Neffe ist 8 Jahre alt und fischt in Kärnten mit Erlaubnisschein im Beisein eines erwachsenen
Kartenbesitzers, der selbst Erlaubnisschein hat. Ist das erlaubt? **Antwort:** Ja, nach § 25 Abs 2 ohne eigene Karte. -/
theorem frage_kaernten_acht_begleitet :
    aufsichtsFischenZulaessig 8 true true true false = some true := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgFischG in
/-- **Frage:** Mein Enkel ist 13 Jahre alt, hat keine Fischerkarte und fischt in Salzburg mit mir als volljähriger
Fischereiausübungsberechtigter an seiner Seite. Ist das erlaubt? **Antwort:** Ja, nach § 15 Abs 3 Z 1 bis zum
vollendeten 15. Lebensjahr, wenn er begleitet ist. -/
theorem frage_salzburg_dreizehn_begleitet :
    fischenSbg 13 true false = .begleitet := by
  decide

open AustrianLawLean.SbgFischG in
/-- **Frage:** Ich bin 14 Jahre alt, habe keine Fischerkarte und fische in Salzburg allein. Ist das erlaubt?
**Antwort:** Nein. Ohne Karte ist das Fischen nach § 15 Abs 1 nur erlaubt, wenn ein Begleitfall nach § 15 Abs 3 Z 1
vorliegt (bis zum vollendeten 15. Lebensjahr und begleitet); allein fischt er nicht. Die Ausnahmen Z 2 und Z 3 sind
nicht modelliert. -/
theorem frage_salzburg_vierzehn_allein :
    fischenSbg 14 false false = .nichtErlaubt := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirFischG in
/-- **Frage:** Ich bin 13 Jahre alt und möchte in Tirol eine Fischerkarte haben, auch mit Prüfung. Bekomme ich sie?
**Antwort:** Nein. Nach § 16 Abs 2 gibt es die Tiroler Fischerkarte erst ab vollendetem 14. Lebensjahr. -/
theorem frage_tirol_dreizehn_keine_karte :
    tirolKarteAusstellbar 13 true false = false := by
  decide

open AustrianLawLean.TirFischG in
/-- **Frage:** Ich habe mein 14. Lebensjahr vollendet und die fachliche Eignung durch eine Prüfung nachgewiesen.
Bekomme ich die Tiroler Fischerkarte? **Antwort:** Ja, nach § 16 Abs 2 und 3 lit a, sofern kein Versagungsgrund nach
§ 18 Abs 1 vorliegt (das Modell setzt keinen an). -/
theorem frage_tirol_vierzehn_mit_eignung :
    tirolKarteAusstellbar 14 true false = true := by
  decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgFischG in
/-- **Frage:** Ich möchte in Vorarlberg für drei Wochen eine Fischereierlaubnis bekommen, habe aber keinen
Fischerausweis. Ist das möglich? **Antwort:** Nein. Eine Erlaubnis für länger als zwei Wochen verlangt nach § 12 Abs 2
den Fischerausweis (§ 14). -/
theorem frage_vorarlberg_drei_wochen_ohne_ausweis :
    erlaubnisZulaessig 30 true false = false := by
  decide

open AustrianLawLean.VbgFischG in
/-- **Frage:** Ich möchte in Vorarlberg eine Erlaubnis für zwei Wochen, ohne Fischerausweis. Ist das möglich?
**Antwort:** Ja, nach § 12 Abs 2 Satz 1: eine Erlaubnis, die nicht länger als zwei Wochen gilt, verlangt
keinen Ausweis. Ab sieben Jahren (§ 12 Abs 2 Satz 3). -/
theorem frage_vorarlberg_zwei_wochen_ohne_ausweis :
    erlaubnisZulaessig 30 false false = true := by
  decide

/-! ## Wien -/

open AustrianLawLean.WrFischG in
/-- **Frage:** Mein Kind ist 10 Jahre alt, hat keine Fischerkarte und möchte in Wien unter meiner Aufsicht fischen.
Ist das erlaubt? **Antwort:** Ja, nach § 27 Abs 2 (Lesart der Altersgrenze, siehe Dateikopf), wenn ich als Fischereiausübungsberechtigter
(Eigentümer, Pächter oder Bewirtschafter) das Fischen gestatte und als volljährige, zur Fischerei berechtigte Person die Aufsicht führe. -/
theorem frage_wien_zehn_unter_aufsicht :
    unmuendigFischenGestattet 10 true true = true := by
  decide

open AustrianLawLean.WrFischG in
/-- **Frage:** Mein Kind ist 10 Jahre alt. Bekommt es eine eigene Wiener Fischerkarte? **Antwort:** Nein. Nach § 30 lit a
(Lesart: bis zum vollendeten 14. Lebensjahr) wird die Karte an Kinder dieses Alters nicht ausgestellt. -/
theorem frage_wien_zehn_keine_karte :
    karteVerweigert 10 = true := by
  decide

end AustrianLawLean.Fragen.FischereiLaender
