import AustrianLawLean.KrntLSG.Landessymbole
import AustrianLawLean.OoeLSG.Landessymbole
import AustrianLawLean.VlbgLSG.Landessymbole

/-!
# Fragen: Landeswappen in Kärnten, Oberösterreich und Vorarlberg

Beispielfragen an die Module `KrntLSG.Landessymbole`, `OoeLSG.Landessymbole` und `VlbgLSG.Landessymbole`. Die Antworten
gelten für die Fassungen am 31. Dezember 2026.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EhrungenSymbole

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- **Frage:** Darf in Kärnten ein Sportverein das Kärntner Landeswappen auf seine Vereinsfahne drucken, ohne dass das Land es ihm
    verliehen hat?
    **Antwort:** Nein, das ist verboten: Ohne eine Grundlage ist die Führung des Landeswappens nach § 5 Abs 2 K-LSG untersagt, und
    die Vereinsfahne gehört zu den Beispielen des § 3 Abs 1. -/
theorem frage_krnt_vereinsfahne :
    KrntLSG.Landessymbole.fuehrungVerboten ⟨2026, 12, 31⟩ ja .keine = ja := by decide

/-- **Frage:** Eine GmbH in Kärnten hat das Landeswappen als Auszeichnung erhalten. Verlegt sie ihren Sitz nach Deutschland: Muss
    das Land ihr die Berechtigung entziehen?
    **Antwort:** Ja, die Berechtigung ist zu widerrufen. Die Verlegung des Sitzes ins Ausland ist ein Widerrufsgrund nach § 8 Abs 3
    lit f K-LSG, und der Widerruf ist Pflicht. Bis zum Widerruf besteht die Berechtigung weiter. -/
theorem frage_krnt_sitzverlegung :
    KrntLSG.Landessymbole.widerrufPflicht ⟨2026, 12, 31⟩
      { traeger := .juristisch, voraussetzungWeggefallen := nein, missbrauchZuBefuerchten := nein,
        abweichend := false, insolvenz := false, wahlrechtAusschluss := false, sitzverlegung := true } = ja := by decide

/-- **Frage:** Die Behörde verhängt in Kärnten wegen unbefugter Führung des Landeswappens eine Geldstrafe von 2 500 Euro. Ist das
    zulässig?
    **Antwort:** Nein, die Geldstrafe ist höchstens 2 180 Euro (§ 14 Abs 2 K-LSG). -/
theorem frage_krnt_geldstrafe :
    KrntLSG.Landessymbole.geldstrafeZulaessig 250000 = nein := by decide

/-- **Frage:** Darf in Oberösterreich ein Verein das Landeswappen als Ehrenzeichen für seine Mitglieder führen, ohne dass es ihm verliehen
    wurde?
    **Antwort:** Nein. Die Führung ist ohne Grundlage verboten (§ 7 Abs 2 und § 8 Abs 4 LSG OÖ); eine Verleihung nach § 8 Abs 1 ist
    die Ausnahme. -/
theorem frage_ooe_verein_ehrenzeichen :
    OoeLSG.Landessymbole.fuehrungVerboten ⟨2026, 12, 31⟩ ja .keine = ja := by decide

/-- **Frage:** Ein Verein in Oberösterreich ist untergegangen, das heißt, seine Rechtspersönlichkeit ist beendet. Erlischt damit das
    Recht, das Landeswappen zu führen?
    **Antwort:** Ja. Mit dem Untergang einer juristischen Person erlischt das Recht ohne weiteres (§ 9 Abs 1 lit b Z 1 LSG OÖ). Ob eine bloße
    Auflösung mit Abwicklung genügt, sagt der Text nicht. -/
theorem frage_ooe_aufloesung :
    OoeLSG.Landessymbole.erlischt ⟨false, true, false, false, nein, false⟩ = ja := by decide

/-- **Frage:** Ein Verein in Oberösterreich leistet besonders viel für das Land und möchte das Landeswappen als Ehrenzeichen führen.
    Muss die Landesregierung ihm das Recht zur Führung des Landeswappens verleihen?
    **Antwort:** Nein. Die Landesregierung kann verleihen, muss es aber nicht (§ 8 Abs 1 LSG OÖ); ob sie es tut, entscheidet sie
    selbst. -/
theorem frage_ooe_verleihung_kann :
    OoeLSG.Landessymbole.verleihungMoeglich ja nein ja ≠ ja := by decide

/-- **Frage:** Eine gemeinnützige Gemeinde-Initiative in Vorarlberg möchte das Landeswappen auf ihrer Website führen. Muss das Land
    es ihr erlauben?
    **Antwort:** Nein. Das Land kann das Recht mit Bescheid verleihen, wenn die Voraussetzungen erfüllt sind (§ 5 Abs 1 LS-G
    Vorarlberg); eine Pflicht dazu besteht nicht. Ob die Voraussetzungen im Einzelfall vorliegen, ist eine Wertung, die hier offen bleibt. -/
theorem frage_vlbg_verleihung_kann :
    VlbgLSG.Landessymbole.verleihungMoeglich ⟨2026, 12, 31⟩ ja true ja ≠ ja := by decide

/-- **Frage:** Ein Gewerbebetrieb in Vorarlberg verwendet das Landeswappen auf seinem Geschäftsschild, als wäre er staatlich beauftragt.
    Ist das erlaubt?
    **Antwort:** Nein. Erweckt das Schild den Eindruck einer staatlichen Berechtigung, ist das ohne Verleihung eine verbotene Führung.
    Auch sonst ist eine Verwendung unzulässig, die geeignet ist, eine solche Berechtigung vorzutäuschen (§§ 2, 4 und 9 LS-G). -/
theorem frage_vlbg_geschaeftsschild :
    VlbgLSG.Landessymbole.fuehrungVerboten ja .keine = ja ∧
    VlbgLSG.Landessymbole.verwendungUnzulaessig false ja offen = ja := by decide

end AustrianLawLean.Fragen.EhrungenSymbole
