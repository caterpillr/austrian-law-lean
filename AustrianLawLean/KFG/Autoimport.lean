import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.AVG.Fristen
import AustrianLawLean.FSG.Stichtag

/-!
# Auto aus einem anderen EU-Staat in Österreich anmelden (§§ 28a bis 28d, 31a KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 28. Dezember 2026. § 28a (`NOR40277008`), § 28b (`NOR40279583`), § 28c (`NOR40277010`), § 28d (`NOR40277011`), § 31a (`NOR40251897`).

* **Papier:** Das Auto braucht eine Übereinstimmungsbescheinigung (COC). Hat eine Behörde im Ausland sie bei der Anmeldung eingezogen, genügt die ausländische Zulassungsbescheinigung. Ist sie verloren, sagt das Gesetz nicht klar, ob ihre Ausstellung genügt.
* **Daten eintragen:** Bevor das Auto zugelassen wird, müssen seine Daten in die Genehmigungsdatenbank. Das macht der österreichische Vertreter des Herstellers für höchstens 180 Euro samt Umsatzsteuer.
* **Kein Vertreter?** Gibt es keinen oder trödelt er, trägt auf Antrag der Landeshauptmann ein.
* **Pickerl:** Ist eine Prüfung schon fällig, will der Landeshauptmann zuerst das Pickerl-Gutachten sehen. Eine gültige technische Untersuchung aus einem anderen EU-Staat ersetzt es.
* **Einzeln genehmigt:** Hat das Auto im Ausland nur eine Einzelgenehmigung, beantragen Sie eine Einzelgenehmigung beim Landeshauptmann. Anerkannt wird die ausländische, wenn das Auto EU-Recht erfüllt oder die fremden Vorschriften gleichwertig sind.
* **Seit wann:** Der Vertreter des Herstellers musste bei Autos mit ausländischer EU-Genehmigung bis 29. Juli 2026 ebenfalls auf das Pickerl warten. Dieser Satz ist am 30. Juli 2026 weggefallen. Die Fassung davor galt seit 24. April 2026; für frühere Zeiten ist das Modell nicht geprüft, beim Pickerl gibt es dann `offen` an.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): `KFG 1967 §28a`, `§28b`, `§28c`, `§28d` und `§31a` je 0 Treffer bei VwGH, OGH und VfGH.

## Zweifel

* **Verweis ohne Ziel:** § 37 Abs 2 lit h spricht noch vom „erforderlichen“ Gutachten nach § 28b Abs 1. Dort steht seit 30. Juli 2026 keines mehr. Die anderen Verweise in diesem Satz haben noch ein Ziel. Bei der Zulassung selbst ist ein fälliges Gutachten trotzdem vorzulegen (siehe `KFG.Zulassung`).
* **Nicht gleichwertig, aber ungefährlich:** Bei der Anerkennung einer Einzelgenehmigung regelt § 31a Abs 6 nur zwei Fälle. Fehlt die Gleichwertigkeit und besteht zugleich kein erhebliches Risiko, sagt er nichts. Die Verordnung (EU) 2018/858 geht weiter: Nach Art 46 Abs 3 lässt ein Staat das Auto zu, wenn er keinen begründeten Anlass zur Annahme hat, dass die fremden Vorschriften nicht gleichwertig sind oder das Auto sie nicht erfüllt. Ein Risiko verlangt sie für die Ablehnung nicht. Das Modell gibt `offen` an.
* **Verlorene COC:** § 28b Abs 1 lässt es bei einem im Ausland zugelassenen Auto genügen, dass eine Übereinstimmungsbescheinigung „ausgestellt wurde“. Ob man sie dann noch vorlegen muss, sagt er nicht. Das Modell gibt `offen` an.
* **60 Tage bei der Kleinserie:** Fällt der letzte Tag auf ein Wochenende oder einen Feiertag, rechnet das Modell nach § 33 Abs 2 AVG auf den nächsten Werktag. Dass diese Regel auch für Entscheidungsfristen der Behörde gilt, ist eine Lesart.
* **Steuern:** Zur Normverbrauchsabgabe und zu einer Sperre durch das Finanzamt sagt dieses Modell nichts.

## Nicht modelliert

* @nicht-modelliert 10011384/p28a/abs1: Zuständigkeit des Ministers für EU-Genehmigungen.
* @nicht-modelliert 10011384/p28a/abs2: Ausnahmen für Kleinserien und auslaufende Serien.
* @nicht-modelliert 10011384/p28a/abs3: Antrag des Herstellers.
* @nicht-modelliert 10011384/p28a/abs4: Ermächtigung für eine Verordnung über die Unterlagen.
* @nicht-modelliert 10011384/p28a/abs4a: Unterlagen und Fahrzeuge für die Prüfung.
* @nicht-modelliert 10011384/p28a/abs4b: Erteilung der EU-Genehmigung an den Hersteller.
* @nicht-modelliert 10011384/p28a/abs5: Qualitätssicherung des Herstellers.
* @nicht-modelliert 10011384/p28a/abs6/satz1: Ausstellung der Übereinstimmungsbescheinigung.
* @nicht-modelliert 10011384/p28a/abs6/satz4: Vermerk der ersten Zulassung.
* @nicht-modelliert 10011384/p28a/abs6/satz8: Datenauszug für den Antragsteller.
* @nicht-modelliert 10011384/p28a/abs7: Stichproben in der Produktion.
* @nicht-modelliert 10011384/p28a/abs8: Anzeige von Änderungen der Produktion.
* @nicht-modelliert 10011384/p28a/abs9: Entziehung der EU-Genehmigung.
* @nicht-modelliert 10011384/p28a/abs10: Ungültigkeit der EU-Genehmigung.
* @nicht-modelliert 10011384/p28a/abs11: Kein zweiter Antrag in einem anderen Staat.
* @nicht-modelliert 10011384/p28b/abs1/satz1: Ausstellung der Übereinstimmungsbescheinigung.
* @nicht-modelliert 10011384/p28b/abs1/satz2: Anzeige der EU-Genehmigung beim Minister.
* @nicht-modelliert 10011384/p28b/abs1/satz5: Vermerk der ersten Zulassung.
* @nicht-modelliert 10011384/p28b/abs1/satz7: Datenauszug für den Antragsteller.
* @nicht-modelliert 10011384/p28b/abs2: Prüfrechte des Ministers.
* @nicht-modelliert 10011384/p28b/abs3: Mitteilung an den anderen Staat.
* @nicht-modelliert 10011384/p28b/abs4: Vorgehen bei gefährlichen Fahrzeugtypen.
* @nicht-modelliert 10011384/p28b/abs5/satz3: Vermerk der ersten Zulassung.
* @nicht-modelliert 10011384/p28b/abs5/satz7: Datenauszug für den Antragsteller.
* @nicht-modelliert 10011384/p28b/abs5/satz8: Tarif des Landeshauptmanns; die Höhe steht in einer Verordnung.
* @nicht-modelliert 10011384/p28b/abs5/satz9: Vermerk eines abgebrochenen Verfahrens.
* @nicht-modelliert 10011384/p28b/abs5a: Fehlende Daten beschafft der Antragsteller, notfalls mit Hilfe des Herstellers.
* @nicht-modelliert 10011384/p28b/abs5b: Eintragung durch Dienstleister für Händler mit dringendem wirtschaftlichen Interesse.
* @nicht-modelliert 10011384/p28b/abs6/satz1: Anzeige einer unbekannten EU-Genehmigung.
* @nicht-modelliert 10011384/p28b/abs6/satz2: Anfrage beim anderen Staat.
* @nicht-modelliert 10011384/p28b/abs6/satz4: Vermerk der Zurückweisung.
* @nicht-modelliert 10011384/p28c: Pflichten der Hersteller (Rückruf, Informationen, gefährliche Teile).
* @nicht-modelliert 10011384/p28d/abs1: Genehmigung von Kleinserien.
* @nicht-modelliert 10011384/p28d/abs2: Verfahren und Typenschein bei Kleinserien.
* @nicht-modelliert 10011384/p28d/abs3: Kopie für andere Staaten.
* @nicht-modelliert 10011384/p28d/abs5/satz2: Vorführen der Fahrzeuge.
* @nicht-modelliert 10011384/p28d/abs5/satz4: Eintragung durch Dienstleister.
* @nicht-modelliert 10011384/p28d/abs6: Dasselbe Verfahren für einzelne Fahrzeuge aus einer Kleinserie.
* @nicht-modelliert 10011384/p31a/abs1: EU-Einzelgenehmigung durch den Landeshauptmann.
* @nicht-modelliert 10011384/p31a/abs2: Landeshauptmann als technischer Dienst.
* @nicht-modelliert 10011384/p31a/abs3: Antragsteller und Zuständigkeit.
* @nicht-modelliert 10011384/p31a/abs4: Gutachten und Genehmigungsbogen.
* @nicht-modelliert 10011384/p31a/abs5: Erklärung für andere Staaten.
* @nicht-modelliert 10011384/p31a/abs6/satz1: Antrag beim Landeshauptmann.
* @nicht-modelliert 10011384/p31a/abs6/satz4: Gutachten vor der Entscheidung.
* @nicht-modelliert 10011384/p31a/abs8: Tarif für Prüfungen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 28a bis 28d, 31a KFG: Auto aus dem EU-Ausland (COC, Eintragung in die Genehmigungsdatenbank bis 180 Euro, Pickerl, ausländische Einzelgenehmigung) | `import_papier`, `import_eintragung`, `import_pickerl`, `import_einzelgenehmigung`

namespace AustrianLawLean.KFG.Autoimport

open Grundlagen.Wertung (Wertung)
open Grundlagen (Datum)
open FSG.Stichtag (seit)

/-! ### Papier und Eintragung -/

/-- §§ 28a Abs 6, 28b Abs 1 und 5: Reicht das Papier? Eine gültige Übereinstimmungsbescheinigung (`coc`), oder die ausländische Zulassungsbescheinigung, wenn das Auto dort zugelassen war und die Bescheinigung eingezogen wurde. War es dort zugelassen und fehlt die Bescheinigung aus einem anderen Grund, bleibt es `offen`.
    * @key 10011384/p28a/abs6/satz7
    * @key 10011384/p28b/abs1/satz6
    * @key 10011384/p28b/abs5/satz6 -/
def papierReicht (coc warImAuslandZugelassen cocEingezogen zulassungsbescheinigung : Bool) : Wertung :=
  if coc || (warImAuslandZugelassen && cocEingezogen && zulassungsbescheinigung) then .ja
  else if warImAuslandZugelassen && !cocEingezogen then .offen else .nein

/-- Wer die Daten einträgt. -/
inductive Stelle where
  /-- Hersteller oder sein Vertreter in Österreich. -/
  | vertreter
  | landeshauptmann
  /-- Vorerst niemand. -/
  | niemand
  deriving DecidableEq, Repr

/-- Auto mit EU-Typgenehmigung aus einem anderen Staat und mit ausreichendem Papier. -/
structure Lage where
  /-- Der Hersteller hat einen Bevollmächtigten in Österreich. -/
  vertreterVorhanden : Bool
  /-- Er trägt die Daten ohne Verzug ein. -/
  traegtUnverzueglichEin : Bool
  /-- Der andere Staat hat die Typgenehmigung dem Minister übermittelt. -/
  genehmigungUebermittelt : Bool
  /-- Der rechtmäßige Besitzer beantragt die Eintragung beim Landeshauptmann. -/
  antrag : Bool
  deriving DecidableEq, Repr

/-- §§ 28a Abs 6, 28b Abs 1, 5 und 6: Wer trägt die Daten ein? Zuerst der Vertreter. Sonst auf Antrag der Landeshauptmann, wenn die Typgenehmigung dem Minister vorliegt; bestreitet sie der andere Staat, weist er den Antrag zurück.
    * @key 10011384/p28a/abs6/satz2
    * @key 10011384/p28a/abs6/satz3
    * @key 10011384/p28b/abs1/satz3
    * @key 10011384/p28b/abs1/satz4
    * @key 10011384/p28b/abs5/satz1
    * @key 10011384/p28b/abs5/satz2
    * @key 10011384/p28b/abs6/satz3 -/
def traegtEin (l : Lage) : Stelle :=
  if l.vertreterVorhanden && l.traegtUnverzueglichEin then .vertreter else if l.genehmigungUebermittelt && l.antrag then .landeshauptmann else .niemand

/-- § 28b Abs 1a: Höchster Kostenersatz für die Eintragung, in Cent, mit Umsatzsteuer. -/
def entgeltHoechstensCent : Nat := 18000

/-- § 28b Abs 1a: Darf der Vertreter diesen Betrag (in Cent, mit Umsatzsteuer) für die Eintragung verlangen? Höchstens 180 Euro.
    * @key 10011384/p28b/abs1a/satz1
    * @key 10011384/p28b/abs1a/satz2 -/
def entgeltErlaubt (cent : Nat) : Bool := decide (cent ≤ entgeltHoechstensCent)

/-! ### Pickerl -/

/-- Weg der Eintragung. -/
inductive Weg where
  /-- Vertreter, Typgenehmigung aus Österreich (§ 28a). -/
  | vertreterOesterreich
  /-- Vertreter, Typgenehmigung aus einem anderen Staat (§ 28b Abs 1). -/
  | vertreterAndererStaat
  | landeshauptmann
  deriving DecidableEq, Repr

/-- Ältester gelesener Stand der §§ 28a und 28b. -/
def standImport : Datum := ⟨2026, 4, 24⟩

/-- Ab diesem Tag fehlt der Satz über das Pickerl in § 28b Abs 1. -/
def pickerlSatzGestrichen : Datum := ⟨2026, 7, 30⟩

/-- §§ 28a Abs 6 Satz 5, 28b Abs 5 Satz 4: Muss vor der Eintragung ein positives Gutachten da sein, wenn schon eine Begutachtung fällig war? Beim Vertreter mit Typgenehmigung aus einem anderen Staat nur bis 29. Juli 2026. Vor dem 24. April 2026 `offen`.
    * @key 10011384/p28a/abs6/satz5
    * @key 10011384/p28b/abs5/satz4 -/
def gutachtenVorEintragung (w : Weg) (faellig : Bool) (am : Datum) : Wertung := seit standImport am (Wertung.ofBool (faellig && (w != .vertreterAndererStaat || am.lt pickerlSatzGestrichen)))

/-- §§ 28a Abs 6 Satz 6, 28b Abs 5 Satz 5: Womit ist das Gutachten nachgewiesen? Mit dem Pickerl-Gutachten oder einer positiven Untersuchung aus einem anderen EU-Staat, solange keine weitere Begutachtung fällig wurde.
    * @key 10011384/p28a/abs6/satz6
    * @key 10011384/p28b/abs5/satz5 -/
def gutachtenNachgewiesen (pickerlgutachten euUntersuchung weitereFaellig : Bool) : Bool := pickerlgutachten || (euUntersuchung && !weitereFaellig)

/-! ### Kleinserie und Einzelgenehmigung aus dem Ausland -/

/-- § 28d Abs 4: Bis wann entscheidet der Minister, ob er die Kleinserien-Genehmigung eines anderen Staates anerkennt? 60 Tage nach Erhalt. Das ist der gerechnete letzte Tag; fällt er auf einen freien Tag, siehe `kleinserieEntscheidungWerktag`.
    * @key 10011384/p28d/abs4 -/
def kleinserieEntscheidungBis (erhalten : Datum) : Datum := erhalten.plusTage 60

/-- § 28d Abs 4 mit § 33 Abs 2 AVG: Dasselbe, auf den nächsten Werktag verschoben. `k`: die Feiertage. -/
def kleinserieEntscheidungWerktag (k : AVG.Fristen.Kalender) (erhalten : Datum) : Nat := AVG.Fristen.fristEndeTage k erhalten.toTag 60

/-- § 28d Abs 5: Ist die Kleinserien-Genehmigung anzuerkennen? `gleichwertig`: was das Gutachten über die fremden Vorschriften sagt; `none`: Es liegt noch keines vor, dann gibt es noch keine Entscheidung.
    * @key 10011384/p28d/abs5/satz1
    * @key 10011384/p28d/abs5/satz3
    * @key 10011384/p28d/abs5/satz5 -/
def kleinserieAnerkennen (gleichwertig : Option Bool) : Wertung :=
  match gleichwertig with
  | none => .offen
  | some true => .ja
  | some false => .nein

/-- § 31a Abs 6 und 7: Ist die Einzelgenehmigung eines anderen EU-Staats anzuerkennen? Ja, wenn das Auto die EU-Vorschriften erfüllt oder die fremden Vorschriften gleichwertig sind. Nein, wenn sie es nicht sind und das Auto ein erhebliches Risiko ist.
    * @key 10011384/p31a/abs6/satz2
    * @key 10011384/p31a/abs6/satz3
    * @key 10011384/p31a/abs6/satz5
    * @key 10011384/p31a/abs6/satz6
    * @key 10011384/p31a/abs7 -/
def einzelgenehmigungAnerkennen (erfuelltEuVorschriften : Bool) (gleichwertig erheblichesRisiko : Wertung) : Wertung :=
  if erfuelltEuVorschriften then .ja else
  match gleichwertig, erheblichesRisiko with
  | .ja, _ => .ja
  | .nein, .ja => .nein
  | _, _ => .offen

/-! ### Sätze -/

/-- **Papier:** Mit COC geht es immer. Wurde sie eingezogen, genügt die ausländische Zulassungsbescheinigung. Ist sie verloren, bleibt es offen. -/
theorem import_papier :
    papierReicht true false false false = .ja ∧ papierReicht false true true true = .ja ∧ papierReicht false true false true = .offen ∧ papierReicht false true false false = .offen ∧ papierReicht false true true false = .nein ∧ papierReicht false false true true = .nein ∧ papierReicht false false false true = .nein := by decide

/-- **Eintragung:** Der Vertreter des Herstellers trägt ein und darf bis 180 Euro verlangen. Tut er es nicht, hilft auf Antrag der Landeshauptmann. -/
theorem import_eintragung :
    traegtEin ⟨true, true, true, false⟩ = .vertreter ∧ traegtEin ⟨true, false, true, true⟩ = .landeshauptmann ∧ traegtEin ⟨false, false, true, true⟩ = .landeshauptmann ∧ traegtEin ⟨false, true, true, true⟩ = .landeshauptmann ∧ traegtEin ⟨false, false, true, false⟩ = .niemand ∧ traegtEin ⟨false, false, false, true⟩ = .niemand ∧
    entgeltErlaubt 18000 = true ∧ entgeltErlaubt 18001 = false := by decide

/-- **Pickerl:** Der Landeshauptmann verlangt es vor der Eintragung, wenn schon eine Prüfung fällig war. Der Vertreter muss bei ausländischer Typgenehmigung seit 30. Juli 2026 nicht mehr darauf warten. Vor dem 24. April 2026 bleibt es offen. -/
theorem import_pickerl :
    gutachtenVorEintragung .landeshauptmann true ⟨2026, 12, 28⟩ = .ja ∧ gutachtenVorEintragung .landeshauptmann false ⟨2026, 12, 28⟩ = .nein ∧ gutachtenVorEintragung .vertreterOesterreich true ⟨2026, 12, 28⟩ = .ja ∧ gutachtenVorEintragung .vertreterAndererStaat true ⟨2026, 7, 29⟩ = .ja ∧ gutachtenVorEintragung .vertreterAndererStaat true ⟨2026, 7, 30⟩ = .nein ∧ gutachtenVorEintragung .landeshauptmann true ⟨2026, 4, 24⟩ = .ja ∧ gutachtenVorEintragung .landeshauptmann true ⟨2026, 4, 23⟩ = .offen ∧
    gutachtenNachgewiesen true false true = true ∧ gutachtenNachgewiesen false true false = true ∧ gutachtenNachgewiesen false true true = false ∧ gutachtenNachgewiesen false false false = false := by decide

/-- **Einzelgenehmigung aus dem Ausland:** Sie wird anerkannt, wenn das Auto EU-Recht erfüllt oder die fremden Vorschriften gleichwertig sind. Fehlt beides und ist das Auto ein erhebliches Risiko, wird der Antrag abgelehnt. Fehlt beides ohne solches Risiko, sagt § 31a nichts. -/
theorem import_einzelgenehmigung :
    einzelgenehmigungAnerkennen true .nein .ja = .ja ∧ einzelgenehmigungAnerkennen false .ja .ja = .ja ∧ einzelgenehmigungAnerkennen false .nein .ja = .nein ∧ einzelgenehmigungAnerkennen false .nein .nein = .offen ∧ einzelgenehmigungAnerkennen false .offen .ja = .offen := by decide

/-- **Kleinserie:** Der Minister entscheidet binnen 60 Tagen, an einem freien Tag erst bis zum nächsten Werktag, und richtet sich nur nach der Gleichwertigkeit. -/
theorem import_kleinserie :
    kleinserieEntscheidungBis ⟨2027, 1, 10⟩ = ⟨2027, 3, 11⟩ ∧ kleinserieEntscheidungBis ⟨2027, 1, 12⟩ = ⟨2027, 3, 13⟩ ∧ kleinserieEntscheidungWerktag {} ⟨2027, 1, 12⟩ = Datum.toTag ⟨2027, 3, 15⟩ ∧ kleinserieEntscheidungWerktag {} ⟨2027, 1, 10⟩ = Datum.toTag ⟨2027, 3, 11⟩ ∧ kleinserieAnerkennen (some true) = .ja ∧ kleinserieAnerkennen (some false) = .nein ∧ kleinserieAnerkennen none = .offen := by decide +kernel

end AustrianLawLean.KFG.Autoimport
