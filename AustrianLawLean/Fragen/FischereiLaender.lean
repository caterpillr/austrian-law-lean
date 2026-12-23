import AustrianLawLean.TirFischG.Versagung
import AustrianLawLean.KtnFischG.Fischkarte
import AustrianLawLean.SbgFischG.Fischkarte
import AustrianLawLean.TirFischG.Fischkarte
import AustrianLawLean.VbgFischG.Fischkarte
import AustrianLawLean.WrFischG.Fischkarte
import AustrianLawLean.Grundlagen.Wertung

/-!
# Fragen: Fischen in fünf Bundesländern

Beispielfragen an die Module `KtnFischG`, `SbgFischG`, `TirFischG`, `VbgFischG` und `WrFischG`. Die Antworten gelten
im Modell (siehe Dateiköpfe der Module): Schonzeiten und Mindestmaße stehen in den Verordnungen und sind nicht
modelliert. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FischereiLaender

open AustrianLawLean.Grundlagen.Wertung

/-! ## Kärnten -/

open AustrianLawLean.KtnFischG in
/-- **Frage:** Mein Sohn ist 12 Jahre alt und möchte in Kärnten mit Erlaubnisschein fischen. Darf er ohne eigene
Jahresfischerkarte fischen? **Antwort:** Nein. Ab 10 Jahren braucht ein Kind nach § 25 Abs 2a eine eigene gültige
Karte (oder Gastkarte) zusammen mit Erlaubnisschein und Aufsicht. Die Karte bekommt er nach § 27 lit b nur, wenn
ich als gesetzlicher Vertreter zustimme; mit Zustimmung verweigern lit a und b nicht, ob die Karte ausgestellt wird, hängt von den übrigen
Voraussetzungen ab (§ 26, § 27 lit c und d: nicht geprüft). (Nicht modelliert ist § 25 Abs 2b für Personen, die wegen einer
Behinderung die fachliche Eignung nicht aufweisen.) -/
theorem frage_kaernten_zwoelf_ohne_karte :
    aufsichtAbs2Abs2aErfuellt 12 true true true false = some false ∧
    kartePruefungLitAB 12 false = .verweigert ∧
    kartePruefungLitAB 12 true = .litABVerweigernNicht := by
  decide

open AustrianLawLean.KtnFischG in
/-- **Frage:** Mein Neffe ist 8 Jahre alt und fischt in Kärnten mit Erlaubnisschein unter der Aufsicht eines voll
handlungsfähigen Erwachsenen, der Jahresfischerkarte und Erlaubnisschein hat. Ist das erlaubt? **Antwort:** Die Voraussetzungen von
§ 25 Abs 2 sind erfüllt: Das Kind braucht in diesem Alter keine eigene Karte. Nicht geprüft sind der Erlaubnisschein für das Revier
(§ 25 Abs 1 lit b), das Mitführen (Abs 3) und Schonzeiten; ‚erlaubt‘ im Ganzen sagt das Modell daher nicht. -/
theorem frage_kaernten_acht_begleitet :
    aufsichtAbs2Abs2aErfuellt 8 true true true false = some true := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgFischG in
/-- **Frage:** Mein Enkel ist 13 Jahre alt, hat keine Fischerkarte und fischt in Salzburg mit mir als volljährigem,
entscheidungsfähigem Fischereiausübungsberechtigten an seiner Seite. Ist das erlaubt? **Antwort:** Ja, nach § 15 Abs 3 Z 1 bis zum
vollendeten 15. Lebensjahr ohne Fischerkarte, wenn er begleitet ist (das Modell nimmt die Begleitung als Tatsache und unterstellt, dass die
Begleitperson entscheidungsfähig, volljährig und Fischereiausübungsberechtigter ist). Ob er daneben die Erlaubnis des
Bewirtschafters braucht (§ 15 Abs 2), prüft das Modell nicht. -/
theorem frage_salzburg_dreizehn_begleitet :
    fischenSbg 13 true false = .begleitet := by
  decide

open AustrianLawLean.SbgFischG in
/-- **Frage:** Ich bin 14 Jahre alt, habe keine Fischerkarte und fische in Salzburg allein. Ist das erlaubt?
**Antwort:** Nein. Ohne Fischerkarte gestattet § 15 Abs 3 das Fischen in drei Fällen (Abs 5, die Elektrobefischung bei
behördlich angeordneten Fischbestandsuntersuchungen und Maßnahmenprogrammen, betrifft dieses Beispiel nicht). Z 1 (bis zum vollendeten 15. Lebensjahr) verlangt Begleitung, Z 2 (Behinderung) Begleitung und Z 3 (Unterricht) einen anwesenden Ausbildner, jeweils
durch einen entscheidungsfähigen volljährigen Fischereiausübungsberechtigten; allein trifft keiner dieser Fälle zu. Das Modell
bildet nur Z 1 ab und antwortet ‚kein modellierter Grund‘; dass auch Z 2 und Z 3 ausscheiden, folgt aus ihrem Wortlaut, nicht aus
dem Satz. -/
theorem frage_salzburg_vierzehn_allein :
    fischenSbg 14 false false = .keinModellierterGrund := by
  decide

/-! ## Tirol -/

open AustrianLawLean.TirFischG in
/-- **Frage:** Ich bin 13 Jahre alt und möchte in Tirol eine Fischerkarte haben, auch mit Prüfung. Bekomme ich sie?
**Antwort:** Nein. Nach § 16 Abs 2 gibt es die Tiroler Fischerkarte erst ab vollendetem 14. Lebensjahr, gleich wie
§ 18 ausgeht. -/
theorem frage_tirol_dreizehn_keine_karte (d v : Wertung) :
    tirolKarteVoraussetzungen 13 true false false d v = .nein :=
  TirFischG.tirolKarteVoraussetzungen_unter_vierzehn 13 true false false d v (by decide)

open AustrianLawLean.TirFischG in
/-- **Frage:** Ich habe mein 14. Lebensjahr vollendet und die fachliche Eignung durch eine Prüfung nachgewiesen.
Bekomme ich die Tiroler Fischerkarte? **Antwort:** Die Voraussetzungen von § 16 Abs 2 sind erfüllt. Ob ich die Karte bekomme,
hängt dann noch an § 18 Abs 1: Trifft keiner der Gründe lit a bis e zu (Annahme der Frage), liegen die geprüften
Voraussetzungen vor (`ja`). Bin ich etwa wegen einer Übertretung bestraft worden (lit a) und läuft die Dauer noch, hängt es an der
Wertung, ob die Versagung außer Verhältnis stünde; ist sie nicht getroffen, bleibt das Ergebnis offen. Zuständigkeit, Antrag und
Vorlage des Nachweises (§ 16 Abs 1, 3) sind nicht geprüft. -/
theorem frage_tirol_vierzehn_mit_eignung :
    tirolKarteVoraussetzungen 14 true false false .offen .offen = .ja ∧
    tirolKarteVoraussetzungen 14 true false true .ja .offen = .offen := by
  decide

/-! ## Vorarlberg -/

open AustrianLawLean.VbgFischG in
/-- **Frage:** Ich möchte in Vorarlberg für drei Wochen eine Fischereierlaubnis bekommen, habe aber keinen
Fischerausweis (ich bin nicht behindert). Ist das möglich? **Antwort:** Nein. Eine Erlaubnis für länger als zwei Wochen (hier 21 Tage) verlangt nach
§ 12 Abs 2 Satz 1 den Fischerausweis (§ 14). Die Ausnahme des Satzes 2 gilt nur für Personen mit Behinderung, die dann nur in
Begleitung einer fachlich geeigneten Person fischen dürfen. -/
theorem frage_vorarlberg_drei_wochen_ohne_ausweis :
    erlaubnisAbs2Erfuellt 30 21 false false = false ∧
    erlaubnisAbs2Erfuellt 30 21 false true = true := by
  decide

open AustrianLawLean.VbgFischG in
/-- **Frage:** Ich möchte in Vorarlberg eine Erlaubnis für zwei Wochen, ohne Fischerausweis. Ich bin 30 Jahre alt. Ist das möglich?
**Antwort:** § 12 Abs 2 steht nicht entgegen: Eine Erlaubnis, die nicht länger als zwei Wochen gilt (im Modell 14 Tage; schon 15 Tage verlangen den Ausweis), verlangt nach Satz 1
keinen Ausweis, und ab sieben Jahren (Satz 3) steht auch das Alter nicht entgegen. Ob der Bewirtschafter die Erlaubnis erteilt
(§ 12 Abs 1) und ob eine Verordnung nach § 12 Abs 6 mehr verlangt, prüft das Modell nicht. -/
theorem frage_vorarlberg_zwei_wochen_ohne_ausweis :
    erlaubnisAbs2Erfuellt 30 14 false false = true := by
  decide

/-! ## Wien -/

open AustrianLawLean.WrFischG in
/-- **Frage:** Mein Kind ist 10 Jahre alt, hat keine Fischerkarte und möchte in Wien unter meiner Aufsicht fischen.
Ist das erlaubt? **Antwort:** Ja, nach § 27 Abs 2 (für Unmündige, also bis unter 14), wenn ich als Fischereiausübungsberechtigter
(Eigentümer, Pächter oder Bewirtschafter) das Fischen gestatte und als volljährige, zur Fischerei berechtigte Person die Aufsicht führe. -/
theorem frage_wien_zehn_unter_aufsicht :
    unmuendigFischenGestattet 10 true true = true := by
  decide

open AustrianLawLean.WrFischG in
/-- **Frage:** Mein Kind ist 10 Jahre alt. Bekommt es eine eigene Wiener Fischerkarte? **Antwort:** Nein. Nach § 30 lit a
wird die Karte Personen bis zum vollendeten 14. Lebensjahr verweigert; mit 10 Jahren ist das Kind jedenfalls erfasst. Das Modell prüft nur
lit a (lit b und c und der Nachweis der Eignung nach § 28a sind nicht geprüft); der Satz sagt also, dass lit a verweigert, was für die Antwort
‚Nein‘ genügt. -/
theorem frage_wien_zehn_keine_karte :
    karteVerweigertLitA 10 = true := by
  decide

open AustrianLawLean.WrFischG AustrianLawLean.Grundlagen in
/-- **Frage:** Ich bin am 15. Mai 2012 geboren und beantrage am 15. Mai 2026, meinem 14. Geburtstag, eine Wiener Fischerkarte. Verweigert
§ 30 lit a die Karte? **Antwort:** Offen. Nach der Konvention des Repos (`Grundlagen/Lebensalter.lean`: das Alter
gilt am Geburtstag schon, VwGH 95/08/0240) greift lit a an diesem Tag nicht mehr; nach der Ablaufregel (VwGH 84/03/0354) wäre
das 14. Lebensjahr noch nicht vollendet. lit b und c sind nicht geprüft. -/
theorem frage_wien_vierzehnter_geburtstag :
    litAVerweigertW ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ = .offen ∧
    karteVerweigertLitA (Datum.lebensalter ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩) = false ∧
    Datum.vollendetAmAnfang ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = true ∧
    Datum.vollendetNachAblauf ⟨2012, 5, 15⟩ ⟨2026, 5, 15⟩ 14 = false := by
  decide

/-! ## Offene Punkte: Dauer der Versagung, Geburtstag, Fischerausweis -/

open AustrianLawLean.Grundlagen

open AustrianLawLean.TirFischG in
/-- **Frage:** Ich wurde wegen wiederholter Übertretungen des Fischereirechts bestraft, rechtskräftig am 1. März 2023. Kann mir
die Tiroler Fischerkarte am 1. März 2027 noch deswegen versagt werden? **Antwort:** Nein. § 18 Abs 1 lit a lässt längstens drei
Jahre zu, was immer bemessen wurde. Angenommen ist, dass keine Karte eingezogen wurde (§ 18 Abs 2), dass das Straferkenntnis
keinen Verlust der Fähigkeit nach § 62 Abs 5 ausspricht (lit b) und dass kein anderer Grund vorliegt. -/
theorem frage_tirol_vier_jahre_nach_strafe (b : Option (Bemessung .litA)) :
    laeuft ⟨.litA, ⟨2023, 3, 1⟩, none, b, .offen⟩ ⟨2027, 3, 1⟩ = .nein :=
  laeuft_nach_hoechstdauer _ _ (show Datum.gueltig ⟨2023, 3, 1⟩ = true by decide) (show tirolVorStand ⟨2027, 3, 1⟩ = false by decide)
    (show tirolVorStand ⟨2023, 3, 1⟩ = false by decide) (show tirolVorStand ⟨2023, 3, 1⟩ = false by decide)
    (show Datum.toTag ⟨2023, 3, 1⟩ ≤ Datum.toTag ⟨2023, 3, 1⟩ by decide)
    (show Datum.toTag ⟨2023, 3, 1⟩ ≤ Datum.toTag ⟨2027, 3, 1⟩ by decide)
    (show Datum.toTag (Datum.plusMonate ⟨2023, 3, 1⟩ 36) < Datum.toTag ⟨2027, 3, 1⟩ by decide)

open AustrianLawLean.TirFischG in
/-- **Frage:** Ich wurde wegen einer schwerwiegenden Übertretung des Fischereirechts bestraft, rechtskräftig am 1. März 2023 (§ 18
Abs 1 lit a). Meine Tiroler Fischerkarte wird deswegen eingezogen, rechtskräftig am 1. Juni 2027. Läuft die Versagung am
1. Jänner 2028? **Antwort:** Ja, im Modell für jede zulässige Bemessung: Nach § 18 Abs 2 zählt die Dauer ab der
Rechtskraft der Einziehung und beträgt zumindest ein Jahr. Vorausgesetzt ist, dass die Einziehung erfolgt ist; ob sie noch
zulässig war und ob die Versagung außer Verhältnis stünde, ist damit nicht gesagt. -/
theorem frage_tirol_nach_einziehung (b : Option (Bemessung .litA)) :
    laeuft ⟨.litA, ⟨2023, 3, 1⟩, some ⟨2027, 6, 1⟩, b, .offen⟩ ⟨2028, 1, 1⟩ = .ja :=
  laeuft_erstes_jahr _ _ (show Datum.gueltig ⟨2027, 6, 1⟩ = true by decide) (show tirolVorStand ⟨2028, 1, 1⟩ = false by decide)
    (show tirolVorStand ⟨2023, 3, 1⟩ = false by decide) (show tirolVorStand ⟨2027, 6, 1⟩ = false by decide)
    (show Datum.toTag ⟨2023, 3, 1⟩ ≤ Datum.toTag ⟨2027, 6, 1⟩ by decide)
    (show Datum.toTag ⟨2027, 6, 1⟩ ≤ Datum.toTag ⟨2028, 1, 1⟩ by decide)
    (show Datum.toTag ⟨2028, 1, 1⟩ < Datum.toTag (Datum.plusMonate ⟨2027, 6, 1⟩ 12) by decide)

open AustrianLawLean.KtnFischG in
/-- **Frage:** Heute ist mein 14. Geburtstag, und ich beantrage in Kärnten die Jahresfischerkarte ohne Zustimmung meiner
Eltern. Wird sie nach § 27 lit a oder b verweigert? **Antwort:** Offen. Nach einer Lesart (VwGH 95/08/0240) ist das 14. Lebensjahr am
Geburtstag schon vollendet, dann wird die Karte nicht mehr verweigert; nach der anderen (VwGH 84/03/0354) erst mit dem Ende
des Tages, dann heute noch. Zum Kärntner Gesetz ist das nicht entschieden. Ab morgen steht lit b nicht mehr entgegen. -/
theorem frage_kaernten_vierzehnter_geburtstag (geb : Datum) :
    litABVerweigernW geb (Datum.geburtstag geb 14) false = .offen := by
  cases h : (ktnVorStand (Datum.geburtstag geb 14) || Datum.lt (Datum.geburtstag geb 14) geb)
  · exact (litABVerweigernW_offen_gdw geb _ false h).mpr rfl
  · simp [litABVerweigernW, h]

open AustrianLawLean.VbgFischG in
/-- **Frage:** Ich bin am 15. Mai 2012 geboren, mein Vorarlberger Fischerausweis wurde am 1. Juni 2027 ausgestellt. Gilt er am
1. Jänner 2029 noch? **Antwort:** Nein. Nach § 14 Abs 1 Satz 3 verliert er mit Ablauf des Jahres 2028 seine Gültigkeit.
Das Modell liest „noch nicht vollendet“ als Alter bei der Ausstellung; sonst hätte Satz 3 keinen Anwendungsfall
(`VbgFischG.pruefungszeitpunkt_liefe_nie_ab`). -/
theorem frage_vorarlberg_ausweis_mit_fuenfzehn :
    satz3LaesstGueltig ⟨2012, 5, 15⟩ ⟨2027, 6, 1⟩ ⟨2029, 1, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.FischereiLaender
