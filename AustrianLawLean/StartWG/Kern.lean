import AustrianLawLean.Grundlagen.Kuendigungstermin
import AustrianLawLean.Grundlagen.Wertung

/-!
# Startwohnungsgesetz: vorzeitige Kündigung des Mieters und Gerichtsgebühren (§ 5 Abs 4, § 13 Abs 2 StartWG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Startwohnungsgesetz, BGBl. Nr. 264/1982, Gesetzesnummer 10011541, Fassung vom 28. Dezember 2026. Dokumentnummern:
§ 5 `NOR12149277`, § 13 `NOR12149285`, Kopf `NOR11011806`. Das Gesetz steht im RIS mit Anmerkungen zur Landesgeltung: Nach Art II Abs 1 Z 6
BGBl. Nr. 640/1987 gelten §§ 1 bis 4, 6, 7, 9, 12, 14, § 5 Abs 3 und § 8 Abs 1 bis 5 als Landesgesetz; nach Art VII Abs 2 Z 5 BGBl. Nr. 685/1988 gelten
§ 5 Abs 2, 5, 6, § 10, § 15 und § 16 als Landesgesetz (je nach Anmerkung). § 5 Abs 4 und § 13 Abs 2 tragen keine solche
Anmerkung; das Modell prüft nur sie.

## Geltungsbeginn

* Das Gesetz gilt nach der Kopfangabe des RIS seit dem 1. Juli 1982 (BGBl. Nr. 264/1982). `gilt` ist für einen Vertragsabschluss vor diesem
  Tag `nein`, am Tag selbst und danach `ja`.
* § 5 Abs 4 verweist auf „Abs. 3 Z 1“; der Text des Abs 3 steht im RIS nicht abgedruckt (Landesgeltung). Die fünfjährige Befristung kommt
  aus der Rechtsprechung (siehe unten), nicht aus dem abgedruckten Wortlaut.
* Die Fassung ist die des RIS vom Abrufstag; das Modell kennt keine frühere Fassung von § 5 Abs 4 und § 13 Abs 2.

## Was modelliert ist

* **Das Kündigungsende zum Monatsletzten (§ 5 Abs 4):** `kuendigungsende`. Die Frist beträgt drei Monate; die Kündigung wirkt zum letzten
  Tag des Monats, der nach drei vollen Monaten ab dem Zugang folgt (Lesart, siehe unten). Nur dieses Ende wird berechnet; ob die Kündigung
  schriftlich ist, einen wichtigen Grund hat oder vor Ablauf der bedungenen Zeit erfolgt, steht unter „Nicht modelliert“.
* **Die Gerichtsgebührenbefreiung (§ 13 Abs 2):** `befreitNachAbs2`. Eine Nutzfläche über 90 m² schließt die Befreiung feststehend aus;
  sonst folgt die Befreiung den Eingaben `veranlasst` und `vorrangVorGGG`.
* **Das Geltungsdatum:** `gilt` (Vertragsabschluss ab dem 1. Juli 1982).

## Lesarten

* **Monatsletzter nach drei Monaten (§ 5 Abs 4).** „zum Monatsletzten unter Einhaltung einer dreimonatigen Kündigungsfrist“: Das Modell
  rechnet den Zugang plus drei Monate (mit der Klemmregel des Datums) und nimmt den Monatsletzten dieses Monats. Das ist eine Lesart des
  Modells, kein Satz des Gesetzes. Der Monatsletzte ist ein Kündigungstermin, kein Fristende: Die Verschiebung auf einen Werktag ist hier nicht
  angenommen (Gegenlesart: rückt das Ende, wenn der Monatsletzte ein Sonntag oder Feiertag ist). Der Text sagt dazu nichts.
* **Beispiele des wichtigen Grundes (§ 5 Abs 4 Satz 2).** Der Text sagt „insbesondere der Fall, wenn“ und nennt drei Lagen (berufliche Gründe für
  eine Verlegung des Wohnsitzes, erhebliche Änderung der familiären oder wirtschaftlichen Verhältnisse, unvorhersehbare wesentliche
  Beeinträchtigung der Wohnqualität). Nach dem Wortlaut ist in diesen Lagen der wichtige Grund gegeben. Das Modell rechnet den Grund nicht;
  er ist eine Wertung des Rechtsanwenders.
* **Nutzfläche (§ 13 Abs 2).** „die Nutzfläche 90 m 2 nicht übersteigt“: Die Fläche wird in Hundertstel Quadratmeter eingegeben, damit der
  Grenzfall 90 m² exakt ist. Die Nutzfläche selbst berechnet das Modell nicht (§ 3 Z 6 ist nicht modelliert).

**Verhältnis zu § 13 Abs 1 GGG.** Nach § 13 Abs 1 Gerichtsgebührengesetz (`NOR40023411`) sind in Gesetzen ohne Beziehung auf bestimmte
Personen aus sachlichen Gründen gewährte Befreiungen von den Gerichtsgebühren unwirksam, mit aufgezählten Ausnahmen; das StartWG steht
nicht darunter. § 13 StartWG trägt die Fassung vom 1. August 1990 (BGBl. Nr. 460/1990). Ob die Befreiung als spätere Vorschrift vorgeht,
ist nicht geprüft; das Modell entscheidet es nicht.

## Rechtsprechung

* OGH 18. September 1991, 2 Ob 524/91, RS0072988: Die »im § 5 Abs 1 und 3 dieses Gesetzes angeordnete zeitliche Beschränkung solcher
  Mietverträge auf fünf Jahre« soll die Hauseigentümer anregen, leerstehende Wohnungen dem Wohnungsmarkt zuzuführen. Das ist eine
  Zweckaussage (Auslegung), also ein Rechtsprechungssatz. Die Befristung selbst ist nicht modelliert (Abs 1 und 3 sind nicht Teil des Modells).
* OGH, 2 Ob 524/91, RS0072992 (Rechtssatz-Stand 15. Juli 1997, mit § 29 MRG): »Der Abschluß eines Räumungsvergleiches am Ende eines durchsetzbar
  befristeten Mietverhältnisses ist nicht als Umgehungshandlung einer willkürlichen Auflösung des Mietverhältnisses anzusehen.« Nicht modelliert.
* Suche (28. Dezember 2026, RIS, Justiz, Rechtssätze): ‚StartWG § 5‘ zwei Treffer (oben); ‚Startwohnungsgesetz § 13‘ kein Treffer;
  Entscheidungstexte zu ‚Startwohnungsgesetz‘ kein Treffer. Zu § 5 Abs 4 (vorzeitige Kündigung) gibt es keine Entscheidung; die Lesart des
  Monatsletzten ist darum ohne Gericht.

## Befunde

* **Das Kündigungsende ist nicht die Kündigung.** Die Funktion gibt nur das Datum des Monatsletzten nach drei Monaten. Ob eine vorzeitige
  Kündigung wirksam ist, hängt außerdem an Schriftform, am wichtigen Grund und an der Befristung; das Modell prüft davon nichts.
* **Die 90-Quadratmeter-Grenze ist scharf.** Bei 90 m² (9 000 Hundertstel) bleibt die Befreiung, bei 90,01 m² ist sie ausgeschlossen
  (`gebuehr_grenze`); ob sie überhaupt wirkt, hängt am Verhältnis zum GGG.

## Nicht modelliert

* § 1 bis § 4 (Startwohnungen, Mieter, Wohnungsbedarf, Einkommensgrenzen), § 5 Abs 1 bis 3 (Erlöschen der Mietverträge mit Ablauf der
  Vertragsdauer, fünfjährige Befristung nach Abs 3 Z 1, Landesgeltung nach der Anmerkung des RIS).
* § 5 Abs 4 im Einzelnen: die Schriftform der Kündigung, der wichtige Grund als Tatbestand, der Ausschluss, dass die Kündigung vor Ablauf der
  bedungenen Zeit liegen muss, und der Anwendungsbereich (ob ein Startwohnungs-Mietvertrag vorliegt: Tatfrage).
* § 6 (Starthilfe), § 7 (Förderungsvoraussetzungen), § 8 (Objektförderung, Absetzung der Darlehensbeträge, Mietzinsbildung nach §§ 18 und 19
  MRG), § 9 (Darlehensvertrag), § 10 (Fonds), § 11 (Aufbringung der Mittel), § 12 (Mitwirkung der Gemeinden), § 14 bis § 16 (Landesrecht,
  Änderungen anderer Gesetze, Schlussbestimmungen).
* § 13 Abs 1 (Stempel- und Rechtsgebühren, Gebührenpflicht bei Kündigung des Darlehens nach § 33 TP 8 GebG 1957): die Befreiung dieses Absatzes
  ist ohne Schwelle; das Modell rechnet sie nicht.
* Die Zahlung und die Höhe der Förderung; die Mietzinsbildung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 Abs 4 und § 13 Abs 2 StartWG | `kuendigung_grenzen`, `gebuehr_grenze`

namespace AustrianLawLean.StartWG

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Kündigungsende nach § 5 Abs 4: Monatsletzter nach drei vollen Monaten ab dem Zugang der schriftlichen Kündigung (Lesart, siehe Kopf). -/
def kuendigungsende (zugang : Datum) : Datum :=
  AustrianLawLean.Grundlagen.Kuendigungstermin.endeMonate zugang 3

/-- § 13 Abs 2: Befreiung von den Gerichtsgebühren für die durch die Finanzierung veranlassten Eingaben, Amtshandlungen und Rechtsgeschäfte,
    wenn die Nutzfläche 90 m² nicht übersteigt. Die Nutzfläche in Hundertstel Quadratmeter (9 000 = 90 m²). Feststeht `nein`, wenn die Fläche
    zu groß ist. § 13 Abs 1 GGG erklärt sachliche Befreiungen in anderen Gesetzen für unwirksam und nennt das StartWG nicht als Ausnahme
    (`NOR40023411`); ob § 13 Abs 2 StartWG (Fassung ab 1. August 1990) als spätere Vorschrift vorgeht, ist nicht geprüft und darum die
    Eingabe `vorrangVorGGG`. -/
def befreitNachAbs2 (veranlasst vorrangVorGGG : Wertung) (flaecheHundertstel : Nat) : Wertung :=
  if decide (9000 < flaecheHundertstel) then .nein
  else AustrianLawLean.Grundlagen.Wertung.Wertung.und veranlasst vorrangVorGGG

/-- Gilt das Gesetz für einen Vertrag? `stichtag` ist der Tag des Vertragsabschlusses. Ab dem 1. Juli 1982 (Kopf des RIS) `ja`, davor `nein`. -/
def gilt (stichtag : Datum) : Wertung :=
  AustrianLawLean.Grundlagen.Wertung.Wertung.ofBool (Datum.le ⟨1982, 7, 1⟩ stichtag)

/-! ## Sätze -/

/-- Kündigung am 15. März 2027 wirkt zum 30. Juni 2027: Nach drei vollen Monaten ist der 15. Juni erreicht, der Monatsletzte ist der 30. Juni. -/
theorem kuendigung_beispiel :
    kuendigungsende ⟨2027, 3, 15⟩ = ⟨2027, 6, 30⟩ := by
  decide

/-- Kündigungsende an Grenzfällen: Zugang 31. Mai 2027 (Monatsletzter nach drei Monaten: 31. August), 30. November 2026 (der 28. Februar 2027,
    weil der Zielmonat kürzer ist), 1. Juni 2027 (30. September). -/
theorem kuendigung_grenzen :
    kuendigungsende ⟨2027, 5, 31⟩ = ⟨2027, 8, 31⟩ ∧
    kuendigungsende ⟨2026, 11, 30⟩ = ⟨2027, 2, 28⟩ ∧
    kuendigungsende ⟨2027, 6, 1⟩ = ⟨2027, 9, 30⟩ := by
  decide

/-- Die Grenze der Gerichtsgebührenbefreiung: 90 m² (9 000 Hundertstel) bleibt befreit, 90,01 m² ist ausgeschlossen. Bei zu großer Fläche
    ist die Befreiung `nein`, auch wenn die Veranlassung offen ist. -/
theorem gebuehr_grenze :
    befreitNachAbs2 .ja .ja 9000 = .ja ∧ befreitNachAbs2 .ja .ja 9001 = .nein ∧
    befreitNachAbs2 .ja .offen 9000 = .offen ∧ befreitNachAbs2 .ja .nein 9000 = .nein ∧
    befreitNachAbs2 .offen .offen 9001 = .nein ∧ befreitNachAbs2 .nein .offen 8000 = .nein := by
  decide

/-- Geltungsgrenze: Vertrag am 30. Juni 1982 `nein`, am 1. Juli 1982 `ja`. -/
theorem gilt_grenze :
    gilt ⟨1982, 6, 30⟩ = .nein ∧ gilt ⟨1982, 7, 1⟩ = .ja := by
  decide

end AustrianLawLean.StartWG
