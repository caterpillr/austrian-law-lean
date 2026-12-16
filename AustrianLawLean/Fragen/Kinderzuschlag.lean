import AustrianLawLean.EStG.KinderzuschlagAllaussagen

/-!
# Fragen: Kinderzuschlag (§ 104 EStG 1988)

Beispielfragen an `EStG.Kinderzuschlag` und `EStG.KinderzuschlagAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); die Beträge und Grenzbeträge
stammen aus den Fußnoten zu § 104 EStG, nicht aus einer eigenen Berechnung.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderzuschlag

open AustrianLawLean.EStG.Kinderzuschlag
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Mein Kind ist am 20. März 2010 geboren und wird im März 2028 achtzehn. Kommt der Kinderzuschlag nach dem März 2028 wieder? **Antwort:** Nein: ab März 2028 steht er nicht mehr zu, und
    auch später nicht wieder. Nach § 104 Abs 1 Satz 2 EStG steht der Kinderzuschlag ab Beginn des Kalendermonats, in dem das Kind das 18. Lebensjahr vollendet, nicht mehr zu; im Modell ist
    die Altersbedingung bis Februar 2028 `ja` (ob der Zuschlag zusteht, hängt dann noch von den übrigen Voraussetzungen ab; für Monate ab Jänner 2028 kennt das Modell ohnehin keinen Betrag), ab März 2028 `nein`, und ein `nein` bleibt in jedem späteren Monat `nein`
    (`vorAchtz_nein_bleibt`, angewendet im Satz unten für jeden späteren Monat). -/
theorem frage_achtzehn_geburtstag :
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2028 2 = .ja ∧
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2028 3 = .nein ∧
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ 2031 7 = .nein := by decide

/-- Dasselbe für jeden späteren Monat (Anwendung von `vorAchtz_nein_bleibt`). -/
theorem frage_achtzehn_geburtstag_spaeter (j m : Nat) (h : monatsnummer 2028 3 ≤ monatsnummer j m) :
    vorAchtzehntemGeburtstagsmonat ⟨2010, 3, 20⟩ j m = .nein :=
  vorAchtz_nein_bleibt _ 2028 3 j m h (by decide)

/-- **Frage:** Mein Kind ist am 1. November 2008 geboren und wird im November 2026 achtzehn. Steht der Kinderzuschlag für Oktober 2026 noch zu, wenn sonst alles erfüllt ist? **Antwort:** Offen.
    Der Wortlaut sagt nicht, ob ein Lebensjahr am Geburtstag selbst oder erst mit Ablauf des Vortags vollendet ist (Lesart des Modells, keine Aussage des Gesetzes); bei einem Geburtstag am Monatsersten hängt davon ab, ob der Oktober noch zählt.
    Das Modell gibt dann `lesartOffen`, nicht `zu` und nicht `stehtNichtZu`. Bei einem Geburtstag am 2. November 2008 steht er für Oktober 2026 zu
    (`kinderzuschlag_offen_nur_monatserster`: offen gibt es nur bei einem Geburtstag am Monatsersten). -/
theorem frage_geburtstag_monatserster :
    kinderzuschlag { beispiel with geburt := ⟨2008, 11, 1⟩ } = .lesartOffen ∧
    kinderzuschlag { beispiel with geburt := ⟨2008, 11, 2⟩ } = .zu 6160 := by decide +kernel

/-- **Frage:** Der Einkommensteuerbescheid, auf den es ankommt, ist im Dezember 2025 und im Jänner 2026 derselbe. Bleibt dann auch der Betrag des Kinderzuschlags gleich? **Antwort:** Nein. Beide Monate
    gehören zum Bescheid 2024, der Betrag steigt aber von 60 auf 61,60 Euro, weil § 104 Abs 4 Satz 1 EStG den Kinderzuschlag erstmals ab Jänner 2026 vervielfacht, den Grenzbetrag aber
    erst für Bescheide des Jahres 2025 (`betrag_wechselt_im_anspruchszeitraum`; die Beträge stammen aus den Fußnoten zu § 104 EStG). -/
theorem frage_betrag_jahreswechsel :
    bescheidjahr 2025 12 = bescheidjahr 2026 1 ∧ kinderzuschlagBetrag 2025 12 = some 6000 ∧
    kinderzuschlagBetrag 2026 1 = some 6160 := betrag_wechselt_im_anspruchszeitraum

/-- **Frage:** Ich verdiene weniger als die Grenze (Gesamtbetrag der Einkünfte 20 000 Euro, sonstige Bezüge 2 000 Euro, Alleinerzieherin, Bescheid 2025): Kann ich den Kinderzuschlag verlieren,
    weil die Einkünfte niedriger sind? **Antwort:** Nein. Wer bei höherem Gesamtbetrag der Einkünfte Anspruch hat, hat ihn bei niedrigeren Einkünften (sonst gleiche Verhältnisse: Kind unter 18, Kinderabsetzbetrag gewährt, Einkünfte nach § 2 Abs 3 Z 1 bis 4 und Z 1 erfüllt, Bescheid desselben Jahres) in gleicher Höhe
    (`kinderzuschlag_mono_einkuenfte`); im Modell zählen die Einkünfte nur über den Grenzbetrag, nicht als Staffel. -/
theorem frage_weniger_einkuenfte :
    kinderzuschlag { beispiel with gesamtbetragEinkuenfte := 2000000 } = .zu 6160 := by decide +kernel

end AustrianLawLean.Fragen.Kinderzuschlag
