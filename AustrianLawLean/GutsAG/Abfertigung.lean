import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gutsangestelltengesetz: Abfertigung alten Rechts (§ 22 Abs 1, 4, 7; § 41 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Gutsangestelltengesetz (Gesetzesnummer `10008073`), Stand 29. Dezember 2026, abgerufen am 28. Dezember 2026.
Dokumentnummern: § 22 `NOR40052742` (seit 1. 7. 2004; die Vorfassung vom 1. 7. 1990 bis 30. 6. 2004 ist nicht gelesen),
§ 41 `NOR40033075` (seit 1. 7. 2002; Abs 2 in der Fassung BGBl. I Nr. 100/2002). § 22a ist hier nur als Tatbestand
eingegeben (nicht geprüft).

Zitate (Wortlaut der Fassung):
* **§ 22 Abs 1 Satz 1 und 2:** „Hat das Dienstverhältnis ununterbrochen drei Jahre gedauert, so gebührt dem Dienstnehmer bei Auflösung des
  Dienstverhältnisses eine Abfertigung. Diese beträgt das Zweifache des dem Dienstnehmer für den letzten Monat des Dienstverhältnisses
  gebührenden Entgeltes und erhöht sich nach fünf Dienstjahren auf das Dreifache, nach zehn Dienstjahren auf das Vierfache, nach
  fünfzehn Dienstjahren auf das Sechsfache, nach zwanzig Dienstjahren auf das Neunfache und nach fünfundzwanzig Dienstjahren auf das
  Zwölffache des monatlichen Entgeltes.“
* **§ 22 Abs 4:** „Die Abfertigung wird, soweit sie den Betrag des Zweifachen des Monatsentgeltes nicht übersteigt, mit der Auflösung des
  Dienstverhältnisses fällig; der Rest kann vom dritten Monat an in monatlichen im voraus zahlbaren Teilbeträgen abgestattet werden.“
* **§ 41 Abs 2 (Auszug):** „Die §§ 22 und 22a sind auf Dienstverhältnisse, deren vertraglich vereinbarter Beginn nach dem 31. Dezember 2002
  liegt, nicht mehr anzuwenden, soweit nicht durch Verordnung gemäß § 46 Abs. 1 letzter Satz des Betrieblichen Mitarbeitervorsorgegesetzes
  (BMVG), BGBl. I Nr. 100/2002, etwas anderes angeordnet wird.“ Nach demselben Absatz gilt bei einer Vereinbarung nach § 47 Abs 1 und 3
  BMVG das Recht bis zu deren Inkrafttreten.

Eine Abfertigung nach diesem Paragraphen gibt es nur für die Dienstverhältnisse der Übergangsregel des § 41 Abs 2 (Beginn bis 31. 12. 2002).
Für neuere Dienstverhältnisse richtet sich die Abfertigung nach dem BMVG, nicht nach diesem Gesetz. Die Dauer ist eine Eingabe in vollen
Monaten, das Monatsentgelt in Cent.

## Rechtsprechung

Abfrage im RIS (Stand der Textliste vom 28. 12. 2026, Justiz „Gutsangestelltengesetz“ mit Rechtssätzen zu § 22): Ein Rechtssatz
des Reichsgerichts sagt, dem Dienstnehmer gebühre bei einer Kündigung durch den Dienstgeber eine Abfertigung »ohne Rücksicht darauf, ob er
die Kündigung verschuldet hat oder nicht« (RG 17. 6. 1942, 8 RG 29/42, ECLI:AT:RG00002:1942:RS0105181). Das stimmt mit dem Modell überein: Der
Ausschluss nach Abs 7 betrifft nur die dort genannten Fälle, die vom Dienstnehmer ausgehen. Ein weiterer Rechtssatz (RS0123173, OGH
9 ObA 68/07a, 7. 2. 2008) verlangt, Naturalbezüge mit ihrem tatsächlichen Wert im Monatsentgelt anzusetzen (eine Eingabe, nicht gerechnet).
Ein Rechtssatz (RS0105213, RG 8 RG 29/42) betrifft eine vertragliche Verzichtsklausel für den Fall eines Verschuldens des Dienstnehmers;
eine solche Klausel ist nicht eingegeben. Die Ausschlussfrist des § 34 (sechs Monate) gilt nach RS0028477 nicht für Ansprüche auf die
Abfertigung; § 34 ist nicht modelliert. Die Lesarten sind eigene Lesarten.

## Geltungsbeginn

Die Fassung des § 22 gilt seit 1. 7. 2004. `betragCent` gibt für eine Beendigung davor `none`. Die Übergangsregel des § 41 Abs 2 bestimmt,
ob das alte Recht überhaupt gilt: `altesRechtAnwendbar`.

## Nicht modelliert

* § 22 Abs 1 Satz 3 und 4 (Anrechnung der Zeiten bei demselben Dienstgeber als Arbeiter oder Lehrling, Lehrzeiten erst ab sieben Jahren):
  Die Dauer ist als Gesamtzahl einzugeben; die Anrechnung prüft man vorher.
* § 22 Abs 1a (geringfügige Beschäftigung nach VKG oder LAG ist nicht zu berücksichtigen): Eingabe der Dauer ohne diese Zeiten.
* § 22 Abs 2 (Auflösung eines land- oder forstwirtschaftlichen Betriebs, verschlechterte Wirtschaftslage): Billigkeit, eine Wertung.
* § 22 Abs 3 (Betriebsübertragung, Fortsetzung angeboten): Tatsachenfrage, nicht eingegeben.
* § 22 Abs 5 (Versicherungsbezüge werden nur über die gesetzlichen Mindestleistungen angerechnet): Zahl nicht eingegeben.
* § 22 Abs 6 (Tod des Dienstnehmers: halbe Abfertigung, nur für die gesetzlichen Erben): Die Rundung der Hälfte in Cent ist im Gesetz
  nicht geregelt; deshalb nicht gerechnet.
* § 22 Abs 7 (Vorbehalt des § 22a): `ausgeschlossenNach22Abs7` gibt bei einem Tatbestand des § 22a `offen`, sonst den Ausschluss.
* § 22a (Abfertigung auch bei Pension, Berufsunfähigkeit und anderen Fällen; Karenz): gerechnet in `GutsAG.Selbstkuendigung`;
  `ausgeschlossenNach22Abs7` prüft die Fälle nicht und gibt bei einem Vorbehalt `offen`.
* § 22 Abs 8 (Teilzeit wegen Geburt): nicht modelliert.
* § 34 (Ausschlussfrist von sechs Monaten): gerechnet in `GutsAG.Ersatz`; für Abfertigungen gilt sie nach RS0028477 nicht.
* Vertragliche Verzichts- oder Verwirkungsklauseln (RS0105213): nicht eingegeben.
* § 29 (Entgelt bei vorzeitiger Entlassung) und § 31 (Schadenersatz bei Rücktritt): teilweise in `GutsAG.Ersatz`.

## Befunde

* **Vor dem 1. 1. 2003 ist das alte Recht anwendbar, danach nur durch Verordnung (`altesRechtAnwendbar`):** Ein Vertrag, der am 31. 12. 2002
  beginnt, hat die Abfertigung; einer, der am 1. 1. 2003 beginnt, nur wenn eine Verordnung nach dem BMVG es anordnet. Liegt eine Abweichung
  nach dem BMVG vor (Verordnung oder Vereinbarung, `bmvgAbweichung`), ist es für jeden Beginn `offen`, weil ihr Inhalt nicht geprüft ist.
  Die Grenze liegt im Beginn des Vertrags, nicht im Ende des Dienstverhältnisses.
* **Der Faktor springt bei vollen Dienstjahren, also bei 36, 60, 120, 180, 240 und 300 Monaten (`faktor`):** Ein Dienstverhältnis von
  59 Monaten gibt das Zweifache, eines von 60 das Dreifache. Unter 36 Monaten gibt es keine Abfertigung nach Abs 1 (`none`).
* **Der Rest ist bei hoher Abfertigung eine Ratenzahlung (`sofortCent`):** Sofort fällig ist höchstens das Zweifache des Monatsentgelts;
  der Rest kann vom dritten Monat an in monatlichen Teilbeträgen abgestattet werden. Bei 60 Monaten und 3000 Euro Monatsentgelt sind 6000 Euro sofort fällig und 3000 Euro
  später.
-/

-- Modultabelle: § 22 Abs 1, 4, 7 und § 41 Abs 2 GutsAG | `faktor`, `betragCent`, `sofortCent`, `altesRechtAnwendbar`, `ausgeschlossenNach22Abs7`

namespace AustrianLawLean.GutsAG.Abfertigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Vielfaches des letzten Monatsentgelts nach der Dauer des Dienstverhältnisses in vollen Monaten (§ 22 Abs 1): unter drei
Jahren `none` (kein Anspruch), ab 36 Monaten zwei, ab 60 drei, ab 120 vier, ab 180 sechs, ab 240 neun, ab 300 zwölf. -/
def faktor (dauerMonate : Nat) : Option Nat :=
  if dauerMonate < 36 then none
  else if dauerMonate < 60 then some 2
  else if dauerMonate < 120 then some 3
  else if dauerMonate < 180 then some 4
  else if dauerMonate < 240 then some 6
  else if dauerMonate < 300 then some 9
  else some 12

/-- Abfertigung in Cent (§ 22 Abs 1): Faktor mal Monatsentgelt in Cent. `none` für eine Beendigung vor dem 1. 7. 2004 (Vorfassung
nicht gelesen) und für weniger als drei Jahre. -/
def betragCent (stichtag : Datum) (dauerMonate monatsentgeltCent : Nat) : Option Nat :=
  if Datum.lt stichtag ⟨2004, 7, 1⟩ = true then none
  else (faktor dauerMonate).map (fun k => k * monatsentgeltCent)

/-- Sofort fällig (§ 22 Abs 4): höchstens das Zweifache des Monatsentgelts; der Rest kann ab dem dritten Monat in Teilbeträgen gezahlt werden. -/
def sofortCent (betrag monatsentgeltCent : Nat) : Nat :=
  min betrag (2 * monatsentgeltCent)

/-- Altes Recht der Abfertigung anwendbar (§ 41 Abs 2). Liegt eine Abweichung nach dem BMVG vor (`bmvgAbweichung`, Pflichtfeld; ihr Inhalt
ist nicht geprüft), ist es `offen`. Sonst `ja`, wenn der vertragliche Beginn vor dem 1. 1. 2003 liegt (Grenze einschließlich des
31. 12. 2002), und `nein`, wenn er später liegt. -/
def altesRechtAnwendbar (beginn : Datum) (bmvgAbweichung : Bool) : Wertung :=
  if bmvgAbweichung then .offen
  else if Datum.lt beginn ⟨2003, 1, 1⟩ = true then .ja
  else .nein

/-- Ausschluss der Abfertigung nach § 22 Abs 7, mit dem Vorbehalt des § 22a. `kuendigungNehmer`: der Dienstnehmer kündigt. `austritt`:
er tritt ohne wichtigen Grund vorzeitig aus. `entlassungVerschuldet`: ihn trifft ein Verschulden an seiner vorzeitigen Entlassung
(Pflichtfelder, Tatsachen). Die Vorbehalte des § 22a betreffen Kündigung und Austritt, nicht die verschuldete Entlassung.
`pension22a`: ein Pensionsfall nach § 22a Abs 1, der nur die Kündigung betrifft; `geburt22a`: ein Fall der Abs 3, 4 und 4a (Austritt
oder Kündigung nach Geburt oder Karenz). Beide Vorbehalte sind nicht geprüft. `ja`: ausgeschlossen; `offen`, wenn ein Vorbehalt eingreift. -/
def ausgeschlossenNach22Abs7 (kuendigungNehmer austritt entlassungVerschuldet pension22a geburt22a : Bool) : Wertung :=
  if kuendigungNehmer = false && austritt = false && entlassungVerschuldet = false then .nein
  else if entlassungVerschuldet then .ja
  else if (kuendigungNehmer && (pension22a || geburt22a)) || (austritt && geburt22a) then .offen
  else .ja

/-! ## Beispiele an den Grenzen -/

example : faktor 35 = none := by decide
example : faktor 36 = some 2 := by decide
example : faktor 59 = some 2 := by decide
example : faktor 60 = some 3 := by decide
example : faktor 119 = some 3 := by decide
example : faktor 120 = some 4 := by decide
example : faktor 179 = some 4 := by decide
example : faktor 180 = some 6 := by decide
example : faktor 239 = some 6 := by decide
example : faktor 240 = some 9 := by decide
example : faktor 299 = some 9 := by decide
example : faktor 300 = some 12 := by decide

/-- 60 Monate und 3000 Euro (300000 Cent) Monatsentgelt: 900000 Cent insgesamt. -/
example : betragCent ⟨2010, 1, 1⟩ 60 300000 = some 900000 := by decide
/-- Sofort fällig sind 600000 Cent, der Rest 300000 Cent. -/
example : sofortCent 900000 300000 = 600000 := by decide
example : sofortCent 600000 300000 = 600000 := by decide
/-- Eine Beendigung vor dem 1. 7. 2004 ist nach der Vorfassung zu beurteilen (`none`). -/
example : betragCent ⟨2004, 6, 30⟩ 60 300000 = none := by decide

example : altesRechtAnwendbar ⟨2002, 12, 31⟩ false = .ja := by decide
example : altesRechtAnwendbar ⟨2003, 1, 1⟩ false = .nein := by decide
example : altesRechtAnwendbar ⟨2003, 1, 1⟩ true = .offen := by decide

example : ausgeschlossenNach22Abs7 true false false false false = .ja := by decide
example : ausgeschlossenNach22Abs7 false false false false false = .nein := by decide
example : ausgeschlossenNach22Abs7 true false false true false = .offen := by decide
example : ausgeschlossenNach22Abs7 false true false false false = .ja := by decide
example : ausgeschlossenNach22Abs7 false true false false true = .offen := by decide
example : ausgeschlossenNach22Abs7 false false true false true = .ja := by decide
example : altesRechtAnwendbar ⟨2002, 12, 31⟩ true = .offen := by decide

/-- Die sofort fällige Teilsumme ist nie größer als der ganze Betrag. -/
theorem sofortCent_hoechstens_betrag (b m : Nat) : sofortCent b m ≤ b :=
  Nat.min_le_left _ _

end AustrianLawLean.GutsAG.Abfertigung
