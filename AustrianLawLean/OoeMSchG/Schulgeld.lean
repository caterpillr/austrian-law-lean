import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# O.ö. Musikschulgesetz: Schulgeld, Ermäßigung und Erlass auf Antrag (§ 2 Abs 5 O.ö. MSchG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht konsolidiert Oberösterreich, Gesamte Rechtsvorschrift vom 23. Dezember 2026 („Oö. Musikschulgesetz“,
Gesetzesnummer `10000138`, Gesetz vom 16. Mai 1977, LGBl Nr 28/1977). § 2 steht im RIS mit Fassungsbeginn 28. Juni 1977
(Dokumentnummer `LOO12001489`); die Änderung LGBl Nr 134/2021 betrifft andere Bestimmungen. Quelle: Rechtsinformationssystem des
Bundes (RIS), abgerufen am 23. Dezember 2026, CC BY 4.0.

Zitate (Wortlaut der Fassung vom 23. Dezember 2026):
* **§ 2 Abs 5 O.ö. MSchG:** „Als Entgelt für die Ausbildung ist ein angemessener Beitrag zu den Kosten der Landesmusikschulen einzuheben
  (Schulgeld). Das Schulgeld fließt dem Land Oberösterreich zu. Es ist für gleichartige Leistungen in einheitlicher Höhe von der
  Landesregierung festzusetzen. Es kann in berücksichtigungswürdigen Fällen auf Antrag ermäßigt oder erlassen werden.“
* **§ 9 Z 5 O.ö. MSchG (Gemeinde, nur gemeldet):** Die Gemeinde hebt bei ihrer geförderten Musikschule ein Schulgeld in gleicher Höhe wie das
  nach § 2 Abs 5 festgesetzte ein (‚Paraphrase, kein Zitat‘; nicht modelliert, Fassung 2015 bis 2021 des Abschnitts nicht geprüft).

Lesarten (der Wortlaut entscheidet sie nicht):
* **Antrag als Voraussetzung:** Eine Ermäßigung oder ein Erlass setzt nach dem Wortlaut einen Antrag voraus. Ohne Antrag wird das Modell
  als ‚nein‘ geführt (`ermaessigungNachAntrag`). Ob ein Antrag auch nachträglich gestellt werden kann, sagt der Wortlaut nicht.
* **Berücksichtigungswürdig:** Der Wortlaut nennt keine Gründe. Die Wertung bleibt offen, wo die Tatsachen sie nicht tragen.
* **Ermäßigung und Erlass gleich behandelt:** Der Satz nennt beide Arten in einem Atemzug; das Modell gibt ihnen dieselbe Voraussetzung.
* **Kein Betrag:** Das Gesetz legt weder Betrag noch Höchstsatz fest; die Höhe setzt die Landesregierung einheitlich fest. Das Modell
  rechnet keinen Betrag.

Nicht modelliert: Aufgaben und Lehrpersonen (§§ 3 und 4), Leitung und Organisation der Landesmusikschulen, Statut des O.ö. Landesmusikschulwerkes,
Musikschulbeirat, Musikschulplan (§ 14). Kostenmitwirkung und Förderung der Gemeinden (§§ 5, 8 bis 12) stehen in
`OoeMSchG/Foerderung.lean`.

## Geltungsbeginn

§ 2 Abs 5 gilt seit der Stammfassung des Gesetzes vom 28. Juni 1977 (RIS-Fassungsdatum § 2; Änderung LGBl Nr 134/2021 betrifft andere
Bestimmungen). Gelesen: der Übergangsparagraph (§ 16) betrifft die Weiterverwendung von Lehrpersonen, nicht das Schulgeld. Vor dem Stichtag der Stammfassung
gibt `ermaessigungNachStammfassung` `none` aus.

## Rechtsprechung

Abfrage im RIS am 23. Dezember 2026 (Vwgh, Norm ‚OÖ MusikschulG §2‘ und Suchworte): Zur Ermäßigung oder zum Erlass ist
in den Treffern nichts entschieden.

* VwGH 21. 7. 1998, 97/14/0056 (Rechtssatz, `ECLI:AT:VWGH:1998:1997140056.X03`): »Daß die Landesmusikschule
  Peuerbach als Betrieb gewerblicher Art einer Körperschaft öffentlichen Rechts anzusehen ist, ergibt sich daraus,
  daß sie nach § 2 Abs 5 OÖ MusikschulG 1977 nachhaltig Einnahmen (Schulgeld) erzielt.« Er betrifft die
  Kommunalsteuer, nicht die Ermäßigung.
* Zwei weitere Rechtssätze zum Gesetz betreffen Gebühren (VwGH 97/16/0027, 86/16/0067).

## Befunde

* **Ohne Antrag keine Ermäßigung nach § 2 Abs 5 (`ohne_antrag_nein`):** ausgewiesen; Lesart: Antrag als Voraussetzung.
-/

-- Modultabelle: § 2 Abs 5 O.ö. MSchG (Schulgeld, Ermäßigung auf Antrag), VwGH 97/14/0056 | ausgewiesene Sätze zum Antrag

namespace AustrianLawLean.OoeMSchG.Schulgeld

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung


/-- Ermäßigung oder Erlass nach § 2 Abs 5: nur auf Antrag, und nur in berücksichtigungswürdigen Fällen. Ohne Antrag ist keine
    Ermäßigung nach dieser Norm vorgesehen (Lesart, Dateikopf): `nein`. Mit Antrag entscheidet die Wertung „berücksichtigungswürdig“. -/
def ermaessigungNachAntrag (antrag : Bool) (beruecksichtigungswuerdig : Wertung) : Wertung :=
  if antrag then beruecksichtigungswuerdig else .nein

/-- Ohne Antrag keine Ermäßigung oder Erlass nach dieser Norm, auch wenn der Fall berücksichtigungswürdig wäre (ausgewiesen: Auswertung
    des Falls `false`). -/
theorem ohne_antrag_nein (g : Wertung) : ermaessigungNachAntrag false g = .nein := rfl

/-- Eine Ermäßigung oder ein Erlass ist nur mit Antrag ‚ja‘ (ausgewiesen: Auswertung des Falls, in dem das Ergebnis ‚ja‘ ist). -/
theorem ja_nur_mit_antrag (a : Bool) (g : Wertung) (h : ermaessigungNachAntrag a g = .ja) : a = true := by
  cases a with
  | false => simp [ermaessigungNachAntrag] at h
  | true => rfl

/-- Beispiel: Mit Antrag und festgestellter Berücksichtigungswürdigkeit: ‚ja‘. -/
example : ermaessigungNachAntrag true .ja = .ja := rfl

/-- Beispiel: Mit Antrag, die Berücksichtigungswürdigkeit ist offen: ‚offen‘, die Landesregierung entscheidet. -/
example : ermaessigungNachAntrag true .offen = .offen := rfl

/-- Beispiel: Ohne Antrag: ‚nein‘, auch bei festgestellter Berücksichtigungswürdigkeit. -/
example : ermaessigungNachAntrag false .ja = .nein := rfl

/-- Ermäßigung zum Stichtag: ab der Stammfassung vom 28. Juni 1977 die Antwort aus `ermaessigungNachAntrag`, davor `none` (nicht geprüft). -/
def ermaessigungNachStammfassung (stichtag : Datum) (antrag : Bool) (beruecksichtigungswuerdig : Wertung) : Option Wertung :=
  if Datum.le ⟨1977, 6, 28⟩ stichtag then some (ermaessigungNachAntrag antrag beruecksichtigungswuerdig) else none

/-- Vor der Stammfassung gibt das Modell keine Antwort (ausgewiesen: nicht geprüft). -/
theorem vor_stammfassung_nicht_geprueft (a : Bool) (g : Wertung) : ermaessigungNachStammfassung ⟨1977, 6, 27⟩ a g = none := rfl

/-- Beispiel: am 28. Juni 1977 gilt die Stammfassung. -/
example : ermaessigungNachStammfassung ⟨1977, 6, 28⟩ true .ja = some .ja := rfl

end AustrianLawLean.OoeMSchG.Schulgeld
