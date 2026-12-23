import AustrianLawLean.UbG.Voraussetzungen

/-!
# Unterbringung ohne Verlangen: Bescheinigung, Aufnahme, zweites Zeugnis und Vertretung (§§ 8, 10, 14 UbG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Unterbringungsgesetz (UbG, Gesetzesnummer 10002936):
§ 8 (`NOR40245846`), § 10 (`NOR40245848`), § 14 (`NOR40245852`). Alle drei lauten auch in der Fassung vom 1. Jänner 2030 gleich
(`--datum 2030-01-01`); eine kundgemachte künftige Fassung gibt es nicht.

Zitate:
* **§ 8 Abs 1 UbG:** „Eine Person darf gegen oder ohne ihren Willen nur dann in eine psychiatrische Abteilung gebracht werden, wenn sie ein im
  öffentlichen Sanitätsdienst stehender Arzt, ein Polizeiarzt oder ein vom Landeshauptmann ermächtigter Arzt untersucht und bescheinigt, dass die
  Voraussetzungen der Unterbringung vorliegen.“
* **§ 10 Abs 1 UbG:** „Der Abteilungsleiter hat die betroffene Person unverzüglich zu untersuchen. […] Die betroffene Person muss aufgenommen werden, wenn nach seinem
  ärztlichen Zeugnis die Voraussetzungen der Unterbringung vorliegen.“
* **§ 10 Abs 3 UbG:** „Verlangt dies der Patient, sein Vertreter oder der Abteilungsleiter, so hat ein weiterer Facharzt den Patienten spätestens am Vormittag des auf das
  Verlangen folgenden Werktags zu untersuchen und ein zweites ärztliches Zeugnis über das Vorliegen der Voraussetzungen der Unterbringung zu erstellen, es sei denn,
  dass die Anhörung (§ 19) bereits stattgefunden hat oder die Unterbringung bereits aufgehoben worden ist (§ 32); auf dieses Recht hat der Abteilungsleiter den Patienten
  hinzuweisen. Liegen die Voraussetzungen der Unterbringung nach dem zweiten ärztlichen Zeugnis nicht (mehr) vor, so ist die Unterbringung sogleich aufzuheben. […]
  Der Samstag gilt nicht als Werktag.“
* **§ 14 Abs 1 UbG:** „Der Verein wird mit der Aufnahme eines ohne Verlangen untergebrachten Patienten kraft Gesetzes dessen Vertreter und vertritt diesen in dem in diesem
  Bundesgesetz vorgesehenen gerichtlichen Verfahren und bei der Wahrnehmung der insbesondere in den §§ 33 bis 39 verankerten Rechte.“ **Abs 4:** „Durch die in den Abs. 1 bis
  3 genannten Vertretungsbefugnisse werden die Handlungsfähigkeit des Patienten und die Vertretungsbefugnis eines sonstigen Vertreters nicht beschränkt.“ **Abs 6 Satz 3:**
  „Mit Zustimmung des Patienten vertritt er diesen namens seines Vereins bei der Wahrnehmung der in den §§ 33 bis 39 verankerten Rechte; Abs. 4 gilt sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "UbG §3" --gericht Justiz --text` (die ersten zehn Rechtssätze; zu § 8, § 10 und § 14 wurde nicht gesondert abgefragt).
* **OGH RS0127805** (ECLI:AT:OGH0002:2012:RS0127805): »Die Überstellung eines untergebrachten Kranken von einer psychiatrischen Anstalt oder Abteilung in eine andere ist als Teil der ‑ durch
  die Überstellung nicht beendeten ‑ Unterbringung anzusehen. […] Einer Bescheinigung gemäß § 8 UbG bedarf es hiezu nicht.« Das Modell kennt nur die Bringung aus der Freiheit;
  die Überstellung ist nicht modelliert.

## Befunde

* **Nur ein befugter Arzt kann bescheinigen (`ohne_befugte_bescheinigung_unzulaessig`):** Eine Bescheinigung, dass die Voraussetzungen der Unterbringung vorliegen, hilft nur, wenn sie ein Arzt des
  öffentlichen Sanitätsdienstes, ein Polizeiarzt oder ein vom Landeshauptmann ermächtigter Arzt ausgestellt hat (§ 8 Abs 1); die Bescheinigung jedes anderen Arztes genügt im Modell nicht, wenn auch keine Ausnahme
  für die Organe des öffentlichen Sicherheitsdienstes (§ 9 Abs 3 UbG, hier ein Parameter) besteht.
* **Aufnahmepflicht folgt dem Zeugnis (`aufnahme_pflicht_iff`):** Der Abteilungsleiter muss aufnehmen, wenn nach seinem Zeugnis die Voraussetzungen des § 3 vorliegen; sonst darf er nicht aufnehmen
  (§ 10 Abs 1, in Verbindung mit § 3: Es darf „nur“ untergebracht werden, wer die Voraussetzungen erfüllt; die Verneinung ist Folgerung aus dem „nur“, kein eigener Satz des § 10).
* **Wochenende und Feiertage verlängern die Zeit für das zweite Zeugnis (`zweitesZeugnis_beispiele`):** Wird das zweite Zeugnis am Freitag oder am Samstag verlangt, ist spätestens am Vormittag des
  Montags zu untersuchen (der Samstag ist nach dem Wortlaut kein Werktag); vor einem Feiertag gilt der folgende Werktag (`naechsterWerktag_gt`: der Werktag liegt immer nach dem Verlangen).
  Wurde die Person schon vom Gericht angehört oder ist die Unterbringung aufgehoben, entfällt das zweite Zeugnis (`zweitesZeugnisFolge`).
* **Der Verein vertritt kraft Gesetzes nur bei Unterbringung ohne Verlangen (`ohne_verlangen_immer_vertreten`):** Bei der Unterbringung auf Verlangen vertritt er nur mit Zustimmung des Patienten
  (§ 14 Abs 6, `auf_verlangen_nur_mit_zustimmung`).

**Annahmen:** „Werktag“ ist nach dem Wortlaut kein Samstag; das Modell nimmt Montag bis Freitag ohne gesetzliche Feiertage (`UbG.Fristen.keinWerktag`, Feiertage nach § 7 Abs 2 ARG für jedes Jahr); die
Tageszeit („am Vormittag“) ist nicht modelliert. Ob die Aufnahmepflicht des § 10 Abs 1 das Gegenstück „keine Aufnahme ohne Zeugnis“ einschließt, ist Folgerung (siehe oben). Der Verein im Sinn des § 14
ist der für die Patientenanwälte zuständige Verein (§ 13), die Patientenanwälte üben seine Befugnisse aus.

## Nicht modelliert

* Die Untersuchung und Bescheinigung im Einzelnen (§ 8 Abs 2 bis 4: Verordnung, Abklärung milderer Mittel, Inhalt der Bescheinigung), die Ausnahmen für die Organe des öffentlichen Sicherheitsdienstes
  (§ 9 Abs 2 und 3 UbG: Vorführung ohne Bescheinigung etwa bei Gefahr im Verzug, bei einem Facharzt oder Notarzt, bei Fernbleiben bis zu sieben Tagen), die Verständigung der Vertrauensperson und
  der Angehörigen (§ 10 Abs 2, § 17 UbG: Verständigung des Gerichts), die Nichtaufnahme (§ 10 Abs 5 und 6), die Überstellung (RS0127805).
* Die Rechte des Patientenanwalts im Einzelnen (§§ 14 Abs 5, 15, 16), die Vertretung durch einen gewählten Vertreter und die Vertrauensperson (§ 16, § 16a), Handlungsfähigkeit des Patienten (§ 14 Abs 4:
  nur festgehalten, nicht gerechnet).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 10, 14 UbG (Aufnahme, zweites Zeugnis, Vertretung) | `ohne_befugte_bescheinigung_unzulaessig`, `befugte_bescheinigung_genuegt`, `aufnahme_pflicht_iff`, `zweitesZeugnis_nach_verlangen`, `zweitesZeugnis_negativ_hebt_auf`, `ohne_verlangen_immer_vertreten`, `auf_verlangen_nur_mit_zustimmung`

namespace AustrianLawLean.UbG.Aufnahme

open AustrianLawLean.AVG.Fristen (tagNr)
open AustrianLawLean.UbG.Voraussetzungen (Sachverhalt pruefe Voraussetzung Aufnahmeart)
open AustrianLawLean.UbG.Fristen (naechsterWerktag)

/-! ## Bescheinigung vor der Bringung (§ 8 Abs 1) -/

/-- Wer eine Person untersucht und bescheinigt (§ 8 Abs 1). -/
inductive Bescheiniger where
  /-- Ein im öffentlichen Sanitätsdienst stehender Arzt. -/
  | oeffentlicherSanitaetsdienst
  /-- Ein Polizeiarzt. -/
  | polizeiarzt
  /-- Ein vom Landeshauptmann ermächtigter Arzt. -/
  | ermaechtigterArzt
  /-- Ein anderer Arzt. -/
  | andererArzt
  deriving DecidableEq, Repr

/-- § 8 Abs 1: Ein Arzt der drei genannten Arten darf bescheinigen. -/
def befugt : Bescheiniger → Bool
  | .andererArzt => false
  | _ => true

/-- Die Lage vor der Bringung in eine psychiatrische Abteilung gegen oder ohne den Willen der Person. -/
structure Bringung where
  /-- Ein Arzt hat die Person untersucht und bescheinigt, dass die Voraussetzungen der Unterbringung vorliegen. -/
  bescheinigt : Bool
  /-- Welcher Art der Arzt ist, der bescheinigt hat. -/
  arzt : Bescheiniger
  /-- Ein Fall des § 9 Abs 3 UbG liegt vor (Parameter, nicht modelliert). -/
  ausnahmeNachParagraph9 : Bool
  deriving DecidableEq, Repr

/-- Ergebnis für die Bringung gegen oder ohne den Willen. -/
inductive BringungErgebnis where
  /-- Zulässig mit Untersuchung und Bescheinigung eines befugten Arztes (§ 8 Abs 1). -/
  | zulaessigMitBescheinigung
  /-- Zulässig ohne Bescheinigung wegen einer Ausnahme (nach § 9 Abs 3, Parameter). -/
  | zulaessigNachAusnahme
  /-- Weder Bescheinigung eines befugten Arztes noch Ausnahme: nicht zulässig. -/
  | unzulaessig
  deriving DecidableEq, Repr

/-- § 8 Abs 1 UbG: Die Bringung gegen oder ohne den Willen ist nur nach Untersuchung und Bescheinigung eines befugten Arztes zulässig, sonst nur in den Ausnahmefällen. -/
def bringung (b : Bringung) : BringungErgebnis :=
  if b.bescheinigt = true ∧ befugt b.arzt = true then .zulaessigMitBescheinigung
  else if b.ausnahmeNachParagraph9 = true then .zulaessigNachAusnahme
  else .unzulaessig

/-- § 8 Abs 1: Bescheinigt ein nicht befugter Arzt und liegt keine Ausnahme vor, ist die Bringung unzulässig (ausgewiesen: entfaltet `bringung`). -/
theorem ohne_befugte_bescheinigung_unzulaessig (b : Bringung) (h : befugt b.arzt = false) (hA : b.ausnahmeNachParagraph9 = false) :
    bringung b = .unzulaessig := by
  simp [bringung, h, hA]

/-- Die Bescheinigung eines befugten Arztes macht die Bringung nie unzulässig (ausgewiesen: entfaltet `bringung`). -/
theorem befugte_bescheinigung_genuegt (b : Bringung) (h : befugt b.arzt = true) (hb : b.bescheinigt = true) :
    bringung b = .zulaessigMitBescheinigung := by
  simp [bringung, h, hb]

/-! ## Aufnahme (§ 10 Abs 1) -/

/-- Ergebnis der Entscheidung des Abteilungsleiters nach der Untersuchung. -/
inductive Aufnahme where
  /-- Die Person muss aufgenommen werden (§ 10 Abs 1 Satz 3). -/
  | muss
  /-- Die Voraussetzungen der Unterbringung liegen nach dem Zeugnis nicht vor: keine Aufnahme (§ 10 Abs 5, 6 UbG). -/
  | keineAufnahme
  deriving DecidableEq, Repr

/-- § 10 Abs 1 UbG: Aufnahme nach dem ärztlichen Zeugnis des Abteilungsleiters über die Voraussetzungen des § 3. -/
def aufnahme (s : Sachverhalt) : Aufnahme :=
  if pruefe s = .erfuellt then .muss else .keineAufnahme

/-- § 10 Abs 1: Aufnahmepflicht genau dann, wenn das Zeugnis die Voraussetzungen des § 3 bejaht (ausgewiesen: entfaltet `aufnahme`; die Rückrichtung folgt dem „nur“ des § 3). -/
theorem aufnahme_pflicht_iff (s : Sachverhalt) : aufnahme s = .muss ↔ pruefe s = .erfuellt := by
  unfold aufnahme
  split <;> simp_all

/-! ## Zweites ärztliches Zeugnis (§ 10 Abs 3) -/

/-- § 10 Abs 3 Satz 1: Spätestens am (Vormittag des) auf das Verlangen folgenden Werktags hat ein weiterer Facharzt zu untersuchen. verlangtAm ist der Tag des Verlangens. -/
def zweitesZeugnisSpaetestens (verlangtAm : Nat) : Nat :=
  naechsterWerktag verlangtAm

/-- Folge des zweiten Zeugnisses. -/
inductive ZweitesZeugnis where
  /-- Das zweite Zeugnis entfällt, weil die Anhörung (§ 19) schon stattgefunden hat oder die Unterbringung schon aufgehoben ist. -/
  | entfaellt
  /-- Nach dem zweiten Zeugnis liegen die Voraussetzungen nicht (mehr) vor: Die Unterbringung ist sogleich aufzuheben. -/
  | unterbringungAufheben
  /-- Nach dem zweiten Zeugnis liegen die Voraussetzungen vor: Die Unterbringung bleibt (bis zur gerichtlichen Entscheidung). -/
  | unterbringungBleibt
  deriving DecidableEq, Repr

/-- § 10 Abs 3 Satz 1 und 2: Die Folge des zweiten Zeugnisses. -/
def zweitesZeugnisFolge (anhoerungSchonErfolgt schonAufgehoben vorliegenNachZweitemZeugnis : Bool) : ZweitesZeugnis :=
  if anhoerungSchonErfolgt = true ∨ schonAufgehoben = true then .entfaellt
  else if vorliegenNachZweitemZeugnis = true then .unterbringungBleibt
  else .unterbringungAufheben

/-- Das zweite Zeugnis ist nie früher als am Tag nach dem Verlangen fällig (der Werktag liegt nach dem Verlangen). -/
theorem zweitesZeugnis_nach_verlangen (verlangtAm : Nat) : verlangtAm < zweitesZeugnisSpaetestens verlangtAm :=
  UbG.Fristen.naechsterWerktag_gt verlangtAm

/-- Verneint das zweite Zeugnis die Voraussetzungen und ist die Sache noch offen, ist die Unterbringung aufzuheben (§ 10 Abs 3 Satz 2) (ausgewiesen: entfaltet `zweitesZeugnisFolge`). -/
theorem zweitesZeugnis_negativ_hebt_auf :
    zweitesZeugnisFolge false false false = .unterbringungAufheben := by
  decide

/-! ## Vertretung durch den Verein (§ 14 Abs 1 und 6) -/

/-- Wie der Verein den Patienten vertritt. -/
inductive Vertretungsbefugnis where
  /-- Kraft Gesetzes (§ 14 Abs 1): im gerichtlichen Verfahren und bei den Rechten nach §§ 33 bis 39. -/
  | kraftGesetzes
  /-- Nur mit Zustimmung des auf Verlangen untergebrachten Patienten (§ 14 Abs 6 Satz 3). -/
  | mitZustimmung
  /-- Keine Vertretungsbefugnis des Vereins (Unterbringung auf Verlangen, keine Zustimmung); der Patientenanwalt kann den Patienten dennoch vertraulich beraten (§ 14 Abs 6 Satz 1). -/
  | keine
  deriving DecidableEq, Repr

/-- § 14 Abs 1 und 6 UbG: Die Vertretungsbefugnis des Vereins nach der Art der Aufnahme. -/
def vereinsVertretung (art : Aufnahmeart) (zustimmungDesPatienten : Bool) : Vertretungsbefugnis :=
  match art with
  | .ohneVerlangen => .kraftGesetzes
  | .aufVerlangen => if zustimmungDesPatienten = true then .mitZustimmung else .keine

/-- § 14 Abs 1: Bei einer Unterbringung ohne Verlangen ist der Verein immer kraft Gesetzes Vertreter, auch gegen den Willen des Patienten (ausgewiesen: entfaltet `vereinsVertretung`). -/
theorem ohne_verlangen_immer_vertreten (z : Bool) : vereinsVertretung .ohneVerlangen z = .kraftGesetzes := rfl

/-- § 14 Abs 6: Bei einer Unterbringung auf Verlangen vertritt der Verein nur mit Zustimmung des Patienten (ausgewiesen: entfaltet `vereinsVertretung`). -/
theorem auf_verlangen_nur_mit_zustimmung (z : Bool) :
    vereinsVertretung .aufVerlangen z ≠ .kraftGesetzes := by
  cases z <;> simp [vereinsVertretung]

/-! ## Beispiele (jeder Ausgang) -/

/-- Alle Ausgänge von § 8 Abs 1: mit Bescheinigung, mit Ausnahme, unzulässig. -/
theorem bringung_beispiele :
    bringung ⟨true, .polizeiarzt, false⟩ = .zulaessigMitBescheinigung ∧
    bringung ⟨false, .polizeiarzt, true⟩ = .zulaessigNachAusnahme ∧
    bringung ⟨true, .andererArzt, false⟩ = .unzulaessig ∧
    bringung ⟨false, .ermaechtigterArzt, false⟩ = .unzulaessig := by
  decide

/-- Beide Ausgänge von § 10 Abs 1. -/
theorem aufnahme_beispiele :
    aufnahme ⟨true, true, false⟩ = .muss ∧ aufnahme ⟨true, false, false⟩ = .keineAufnahme := by
  decide

/-- Alle Ausgänge des zweiten Zeugnisses. -/
theorem zweitesZeugnisFolge_beispiele :
    zweitesZeugnisFolge true false true = .entfaellt ∧
    zweitesZeugnisFolge false true false = .entfaellt ∧
    zweitesZeugnisFolge false false true = .unterbringungBleibt ∧
    zweitesZeugnisFolge false false false = .unterbringungAufheben := by
  decide

/-- Verlangen am Freitag 8. Jänner 2027: spätestens am Vormittag des Montags 11. Jänner; Samstag 9. Jänner: ebenfalls Montag 11. Jänner; Dienstag 5. Jänner 2027: Mittwoch
    6. Jänner ist Heilige Drei Könige, also Donnerstag 7. Jänner; Mittwoch 13. Jänner: Donnerstag 14. Jänner. -/
theorem zweitesZeugnis_beispiele :
    zweitesZeugnisSpaetestens (tagNr 2027 1 8) = tagNr 2027 1 11 ∧
    zweitesZeugnisSpaetestens (tagNr 2027 1 9) = tagNr 2027 1 11 ∧
    zweitesZeugnisSpaetestens (tagNr 2027 1 5) = tagNr 2027 1 7 ∧
    zweitesZeugnisSpaetestens (tagNr 2027 1 13) = tagNr 2027 1 14 := by
  decide

/-- Alle Ausgänge der Vertretung durch den Verein. -/
theorem vertretung_beispiele :
    vereinsVertretung .ohneVerlangen false = .kraftGesetzes ∧
    vereinsVertretung .aufVerlangen true = .mitZustimmung ∧
    vereinsVertretung .aufVerlangen false = .keine := by
  decide

end AustrianLawLean.UbG.Aufnahme
