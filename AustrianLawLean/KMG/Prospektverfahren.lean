import AustrianLawLean.ESAEG.Erstattung
import AustrianLawLean.Grundlagen.MaterielleFrist

/-!
# Prospektverfahren, Nachtrag, Rücktritt und Prospekthaftung (§§ 2, 6, 7, 8, 21, 22 KMG 2019), Fassungen 2026 und 2027

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0, und künftige Fassung ab 1. Jänner 2027 (BGBl. I Nr. 27/2026; `--datum 2027-01-02`).
Kapitalmarktgesetz 2019 (KMG 2019), Gesetzesnummer `20010729`. Dokumentnummern (geltend, ab 1. 1. 2027): § 2 (`NOR40216514`, `NOR40276838`), § 6 (`NOR40216518`, `NOR40276842`),
§ 7 (`NOR40216519`, `NOR40276843`), § 8 (`NOR40216520`, `NOR40276844`), § 21 (`NOR40216533`, unverändert), § 22 (`NOR40276853`, `NOR40276854`). Das Verfahren zur Prospektprüfung ändert sich
zum 1. Jänner 2027: An die Stelle der Kontrolle durch einen Prospektkontrollor tritt die Billigung durch die FMA; die Haftung des Prospektkontrollors (§ 22 Abs 1 Z 3) entfällt. Die Schwellen
der Prospektpflicht (`KMG.Prospektpflicht`) bleiben gleich. Die Fristrechnung in Arbeitstagen übernimmt `ESAEG.Erstattung.plusArbeitstage` (Montag bis Freitag ohne Feiertage).

Zitate:
* **§ 8 Abs 2 KMG 2019:** „Nach seiner Kontrolle ist der Prospekt durch den Emittenten oder den Anbieter so bald wie praktisch möglich zu veröffentlichen, auf jeden Fall aber spätestens einen Bankarbeitstag
  vor dem Beginn des öffentlichen Angebots.“ Ab 1. 1. 2027 steht „Billigung“ statt „Kontrolle“.
* **§ 7 Abs 1 und 2 KMG 2019 (ab 1. 1. 2027):** „Der Prospekt ist vor der Veröffentlichung vom Emittenten der FMA zur Billigung vorzulegen. Die FMA hat dem Emittenten innerhalb von 10 Arbeitstagen nach Vorlage des Prospekts
  ihre Entscheidung hinsichtlich der Billigung mitzuteilen.“ und „Abweichend von Abs. 1 beträgt die Frist 20 Arbeitstage, wenn das öffentliche Angebot von Veranlagungen einen Emittenten betrifft, der zuvor noch keine
  Veranlagungen öffentlich angeboten hat.“
* **§ 7 Abs 3 Satz 2 KMG 2019 (ab 1. 1. 2027):** „In diesen Fällen beginnt die Frist gemäß Abs. 1 oder 2 ab dem Tag neu zu laufen, an dem der geänderte Prospekt oder die verlangten ergänzenden Informationen bei der FMA eingelangt sind.“
* **§ 7 Abs 6 KMG 2019 (ab 1. 1. 2027):** „Der Prospekt ist nach seiner Billigung 12 Monate für öffentliche Angebote gültig, sofern er um etwaige gemäß § 6 erforderliche Nachträge ergänzt wird.“
* **§ 6 Abs 1 KMG 2019 (bis 31. 12. 2026):** „Gleichzeitig mit der Veröffentlichung ist der Nachtrag vom Anbieter beim Prospektkontrollor zur Kontrolle vorzulegen und von diesem innerhalb von sieben Bankarbeitstagen ab Einlangen
  der Vorlage bei Vorliegen der Voraussetzungen gemäß § 7 Abs. 1 mit dem Kontrollvermerk zu versehen.“
* **§ 6 Abs 1 KMG 2019 (ab 1. 1. 2027):** „Dieser Nachtrag ist vom Anbieter der FMA zur Billigung vorzulegen und bei der Meldestelle zu hinterlegen. Die FMA hat dem Anbieter innerhalb von 5 Arbeitstagen nach Vorlage des Nachtrags ihre
  Entscheidung hinsichtlich der Billigung mitzuteilen.“
* **§ 6 Abs 2 KMG 2019 (beide Fassungen):** „Jedenfalls haben Anleger, die sich bereits zu einem Erwerb oder einer Zeichnung der Veranlagungen verpflichtet haben, nachdem der Nachtragsumstand gemäß Abs. 1 eingetreten ist, aber noch nicht
  veröffentlicht wurde, das Recht, ihre Zusagen innerhalb von zwei Arbeitstagen nach Veröffentlichung des Nachtrags zurückzuziehen.“ und „so steht das Recht auf Zurückziehung sieben Arbeitstage nach Veröffentlichung des Nachtrags zu.“
* **§ 21 Abs 1, 3 und 4 KMG 2019:** „Erfolgt ein prospektpflichtiges Angebot von Wertpapieren oder Veranlagungen ohne vorhergehende Veröffentlichung eines Prospekts, so können Anleger, die Verbraucher im Sinne des § 1 Abs. 1 Z 2 KSchG
  sind, von ihrem Angebot oder vom Vertrag zurücktreten.“ — „Es reicht aus, wenn die Rücktrittserklärung innerhalb der Zeiträume gemäß Abs. 4 abgesendet wird.“ — „Das Rücktrittsrecht nach Abs. 1 erlischt mit Ablauf einer Woche
  nach dem Tag, an dem der Prospekt veröffentlicht wurde.“
* **§ 22 Abs 1 Z 3 KMG 2019 (bis 31. 12. 2026):** „der Prospektkontrollor von Prospekten für Veranlagungen jedoch nur für durch eigenes grobes Verschulden oder grobes Verschulden seiner Leute oder sonstiger Personen, deren Tätigkeit zur
  Prospektkontrolle herangezogen wurde, erfolgte unrichtige oder unvollständige Kontrollen“. Ab 1. 1. 2027: „(Anm.: Z 3 aufgehoben durch Art. 2 Z 23, BGBl. I Nr. 27/2026)“.
* **§ 22 Abs 3, 4, 6, 7 KMG 2019:** „Trifft die Haftpflicht mehrere, so haften sie zur ungeteilten Hand.“ — „Die Haftpflicht kann im Voraus zum Nachteil von Anlegern weder ausgeschlossen noch beschränkt werden.“ — „Die Höhe der Haftpflicht
  gegenüber jedem einzelnen Anleger ist, sofern das schädigende Verhalten nicht auf Vorsatz beruhte, begrenzt durch den von ihm bezahlten Erwerbspreis, zuzüglich Spesen und Zinsen ab Zahlung des Erwerbspreises.“ — „Ansprüche der Anleger
  nach diesem Bundesgesetz müssen bei sonstigem Ausschluss binnen zehn Jahren nach Beendigung des prospektpflichtigen Angebotes gerichtlich geltend gemacht werden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0. Das Inkrafttreten regelt § 30 Abs 6: „[…] § 7 samt Überschrift, § 8 Abs. 1 und 2, […] Entfall des § 9 Z 2, § 10 Abs. 1, […] § 22 Abs. 1 Z 5, § 22 Abs. 1 Schlussteil, § 23 Abs. 1 und 2,
Anlage A und Anlage D in der Fassung des Bundesgesetzes BGBl. I Nr. 27/2026 treten mit 1. Jänner 2027 in Kraft und zugleich treten § 22 Abs. 1 Z 3 und Anlage E außer Kraft.“ (`NOR40276858`). Anschluss: `UGB` (Abschlussprüfer, § 22 Abs 1 Z 5), `AktG`, `VersVG` (Versicherung des Prospektkontrollors bis 2026).

## Rechtsprechung

Abgefragt: `ris.py judikatur "KMG §11" --gericht Justiz --text` (13 Treffer, die ersten zehn Rechtssätze gelesen; `"KMG §22"` und `"KMG 2019 §22"` ergaben keinen Treffer). Die Rechtssätze stehen zu § 11 KMG, der Vorgängerbestimmung der Prospekthaftung (KMG 1991); ihre
Anwendung auf § 22 KMG 2019 ist **Analogie**, das Modell rechnet aus ihnen nichts.
* **OGH RS0108625 (6 Ob 2100/96h, ECLI:AT:OGH0002:1997:RS0108625):** »Voraussetzung für eine Prospekthaftung ist schon angesichts ihres schadenersatzrechtlichen Charakters, dass der in Anspruch Genommene die Unrichtigkeit der Prospektangaben kennt oder kennen musste.«
* **OGH RS0108626 (ECLI:AT:OGH0002:1997:RS0108626):** »Die Ursächlichkeit ist gegeben, wenn sich der Anleger im Vertrauen auf den ihm bekannten Prospekt zum Kauf entschlossen hat«.
* **OGH RS0108627 (ECLI:AT:OGH0002:1997:RS0108627):** »In der Frage des Kausalitätszusammenhanges zwischen mangelhaften Prospektangaben und dem Anlageentschluss eines Anlegers ist ein Anscheinsbeweis nicht zulässig.«

Zur Frist des § 22 Abs 7 (Abfrage 22. 12. 2026, Entscheidungstexte):
* **OGH 8 Ob 14/19w** (24. 9. 2019, `JJT_20190924_OGH0002_0080OB00014_19W0000_000`) nennt sie die »Präklusivfrist des § 11 Abs 7 KMG (alt), nunmehr § 22 Abs 7 KMG 2019«. **OGH 8 Ob 26/16f** (27. 4. 2016, `JJT_20160427_OGH0002_0080OB00026_16F0000_000`): »Bei der genannten Frist handelt es sich um eine Präklusivfrist, die auch auf eine Daueremission anzuwenden ist (6 Ob 16/13s).« Für Präklusivfristen gelten die Regeln über Hemmung und Unterbrechung zumindest analog (8 Ob 129/08s, siehe `Grundlagen.MaterielleFrist`); eine Entscheidung, die das gerade für § 22 Abs 7 ausspricht, ist nicht gelesen. Darum macht eine behauptete Hemmung das Ergebnis nach der Frist `offen`.

## Befunde

* **Zum 1. Jänner 2027 bekommt die Prospektprüfung eine Frist (`ab2027_hat_frist`, `stand2026_keine_frist`):** Bis 31. Dezember 2026 prüft ein Prospektkontrollor und das Gesetz nennt für die Kontrolle des Prospekts keine Frist (nur für den Nachtrag: sieben Bankarbeitstage);
  ab 1. Jänner 2027 muss die FMA binnen zehn Arbeitstagen entscheiden, bei einem Emittenten, der noch nie Veranlagungen angeboten hat, binnen 20 (`erstemission_doppelte_frist`). Beispiel: Vorlage am Montag, 11. Jänner 2027, spätestens Entscheidung am 25. Jänner 2027
  (`beispiel_frist_2027`; mit Feiertagen: Vorlage am 7. Dezember 2026 bei sieben Arbeitstagen, Nachtrag, spätestens 17. Dezember 2026, `beispiel_nachtrag_2026`).
* **Der Nachtrag wird schneller geprüft (`nachtrag_frist_kuerzer`):** sieben Bankarbeitstage bis 31. 12. 2026, fünf Arbeitstage der FMA ab 1. 1. 2027.
* **Spätestens ein Bankarbeitstag vor Angebotsbeginn (`veroeffentlichung_rechtzeitig`):** Beginnt das Angebot am Montag, muss der Prospekt am Freitag davor veröffentlicht sein (Lesart: Bankarbeitstag gleich Montag bis Freitag ohne Feiertage; das KMG erklärt den Begriff nicht).
* **Die Prospekt-Gültigkeit von zwölf Monaten gibt es nur ab 2027 (`gueltigkeit_nur_ab2027`).** Das Modell rechnet den letzten Tag als den Tag gleicher Zahl zwölf Monate nach der Billigung (Lesart, siehe Annahmen).
* **Rücktritt und Zurückziehen (`ruecktritt_ohne_prospekt`, `zurueckziehen_sieben_arbeitstage`):** Ohne vorherige Veröffentlichung des Prospekts können Verbraucher zurücktreten, bis eine Woche nach der späteren Veröffentlichung; solange nicht veröffentlicht ist, läuft die Frist nicht (`ruecktritt_offen_ohne_veroeffentlichung`). Nach einem Nachtrag können Anleger zwei Arbeitstage (Verbraucher: sieben) zurückziehen.
* **Haftungsgrenze (`ersatz_ohne_vorsatz_hoechstens_erwerbspreis`):** Ohne Vorsatz haftet der Prospektverantwortliche gegenüber jedem Anleger höchstens mit Erwerbspreis, Spesen und Zinsen, bei Vorsatz greift diese Grenze nicht. Die Haftung des Prospektkontrollors (nur bei grobem Verschulden) nach Z 3 gibt es ab dem 1. Jänner 2027 nicht mehr (`kontrollor_haftet_nur_bis_2026`); eine Übergangsbestimmung für Kontrollen vor 2027 enthält § 30 nicht, ob sie weiter haften, sagt das Modell nicht.
* **Ausgewiesen:** `stand2026_keine_frist`, `ab2027_hat_frist`, `nachtrag_frist_kuerzer`, `gueltigkeit_nur_ab2027` und `kontrollor_haftet_nur_bis_2026` entfalten die Definitionen der Fassungen und sind keine Aussagen über das Gesetz darüber hinaus.

**Annahmen:** Alle Fristen in Arbeitstagen rechnet das Modell mit `ESAEG.Erstattung.plusArbeitstage` (der Tag der Vorlage zählt nicht mit; Feiertage gibt der Aufrufer an). Das KMG ordnet keine Fristenregel an und erklärt „Arbeitstag“ und „Bankarbeitstag“ nicht (Lesart; AVG und ZPO sind
nicht anwendbar erklärt). „Ablauf einer Woche nach dem Tag“ (§ 21 Abs 4) rechnet das Modell mit sieben Kalendertagen, „zwölf Monate gültig“ (§ 7 Abs 6) und „zehn Jahre“ (§ 22 Abs 7) mit dem Tag gleicher Zahl (Klemmregel am Monatsende), Lesart ohne Rechtsprechung.
Die zwölf Monate sind eine Dauer, in der niemand handeln muss; ihr Ende bleibt am rechnerischen Tag, auch wenn er frei ist (Lesart; die Gegenlesart rückt es nach § 903 Satz 3 ABGB und Art 5 EuFrÜb auf den nächsten Werktag). Die zehn Jahre verlangen eine
Klage; ihr Ende rückt an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag. Eine Entscheidung dazu gerade für das KMG fand sich nicht (Suche 22. 12. 2026, Justiz, Volltext), die Regel gilt für alle materiellen Fristen des Privatrechts (`Grundlagen.Fristende`).
Der Rücktritt nach § 21 Abs 1 setzt voraus, dass das Angebot prospektpflichtig war (siehe `KMG.Prospektpflicht.prospektpflicht`); das prüft der Aufrufer.

## Nicht modelliert

* Der Inhalt der Prüfung (Vollständigkeit, Verständlichkeit, Kohärenz), die Ablehnung der Billigung (§ 7 Abs 4), die Unterbrechung der Frist beim Nachtrag bis zur Beistellung von Unterlagen (§ 6 Abs 1 Fassung bis 2026), Ausschlussgründe und Versicherungspflicht der Prospektkontrollore (§ 7 Abs 4 bis 6, 2026).
* Die Strafbestimmungen (§ 10: Geldstrafe bis 100 000 Euro), die Prospekthaftung im Einzelnen (Haftungsträger, Verschulden, Kausalität, § 22 Abs 1 bis 2, 5, 8 bis 12), Übergangsrecht für Prospekte, die vor 2027 kontrolliert wurden; die frühere fünfjährige Frist des § 11 Abs 7 KMG für Ansprüche, die vor dem 10. August 2005 entstanden sind (RS0129095); der Beginn der zehn Jahre bei Daueremissionen (8 Ob 26/16f; das Ende des Angebots ist eine Eingabe); ob eine rechtzeitige Klage auch gehörig fortgesetzt wurde (§ 1497 ABGB, bei Präklusivfristen analog; `ja` in `rechtzeitigGeltendGemacht` setzt es voraus).
* Die Veröffentlichungswege (§ 8 Abs 3), die Meldestelle (§ 23) und Sonderbestimmungen für Immobilien (§ 9).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 6, 7, 8, 21, 22 KMG 2019 (zwei Fassungen: bis 31.12.2026 und ab 1.1.2027), OGH RS0108625, RS0108626, RS0108627 | `stand2026_keine_frist`, `ab2027_hat_frist`, `erstemission_doppelte_frist`, `nachtrag_frist_kuerzer`, `kontrollor_haftet_nur_bis_2026`, `ersatz_le_schaden`, `ruecktritt_nur_verbraucher_ohne_prospekt`

namespace AustrianLawLean.KMG.Prospektverfahren

open Grundlagen
open Grundlagen.Datum
open ESAEG.Erstattung (arbeitstag plusArbeitstage)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender argKalender)
open Grundlagen.MaterielleFrist (inFristMitHemmung)

/-- Die Fassung des KMG 2019: bis 31. 12. 2026 Prospektkontrolle durch einen Prospektkontrollor, ab 1. 1. 2027 Billigung durch die FMA (BGBl. I Nr. 27/2026). -/
inductive Fassung where
  /-- Fassung vom 9. Dezember 2026 (bis 31. Dezember 2026). -/
  | stand2026
  /-- Fassung ab 1. Jänner 2027. -/
  | ab2027
  deriving DecidableEq, Repr

/-- Wer prüft den Prospekt für Veranlagungen? (§ 7 KMG 2019). -/
inductive Pruefstelle where
  /-- Bis 2026: ein Prospektkontrollor nach § 7 Abs 1 Z 1 bis 4. -/
  | prospektkontrollor
  /-- Ab 2027: die FMA mit Billigung (§ 7 Abs 1). -/
  | fma
  deriving DecidableEq, Repr

/-- Die Prüfstelle nach Fassung. -/
def pruefstelle : Fassung → Pruefstelle
  | .stand2026 => .prospektkontrollor
  | .ab2027 => .fma

/-- Gesetzliche Frist (in Arbeitstagen) für die Entscheidung über den Prospekt für Veranlagungen: ab 2027 zehn, bei einem Emittenten, der noch keine Veranlagungen angeboten hat, 20 Arbeitstage (§ 7 Abs 1 und 2);
    bis 2026 nennt das Gesetz für die Kontrolle des Prospekts keine Frist (`none`). -/
def prospektFrist (f : Fassung) (ersterEmittent : Bool) : Option Nat :=
  match f with
  | .stand2026 => none
  | .ab2027 => some (if ersterEmittent then 20 else 10)

/-- Frist (in Arbeitstagen) für die Entscheidung über den Nachtrag: sieben (Bankarbeitstage, Kontrolle ab Einlangen) bis 2026, fünf (FMA, nach Vorlage) ab 2027 (§ 6 Abs 1). -/
def nachtragFrist : Fassung → Nat
  | .stand2026 => 7
  | .ab2027 => 5

/-- Spätester Tag der Entscheidung über den Prospekt (Vorlage am Tag `vorlage`, bei Nachbesserung der Tag des Einlangens der geänderten Fassung, § 7 Abs 3); `none`, wo das Gesetz keine Frist nennt. -/
def prospektEntscheidungSpaetestens (feiertage : List Datum) (f : Fassung) (ersterEmittent : Bool) (vorlage : Datum) : Option Datum :=
  (prospektFrist f ersterEmittent).map (fun n => plusArbeitstage feiertage n vorlage)

/-- Spätester Tag der Entscheidung über den Nachtrag (§ 6 Abs 1). -/
def nachtragEntscheidungSpaetestens (feiertage : List Datum) (f : Fassung) (vorlage : Datum) : Datum :=
  plusArbeitstage feiertage (nachtragFrist f) vorlage

/-- Der letzte Arbeitstag vor `d` (ausschließlich `d`), höchstens `n` Tage zurückgehend. -/
def vorigerArbeitstag (feiertage : List Datum) : Nat → Datum → Datum
  | 0, d => d
  | n + 1, d => if arbeitstag feiertage (Datum.vortag d) then Datum.vortag d else vorigerArbeitstag feiertage n (Datum.vortag d)

/-- Spätester Tag der Veröffentlichung des Prospekts: ein Bankarbeitstag vor dem Beginn des öffentlichen Angebots (§ 2 Abs 1, § 8 Abs 2). -/
def veroeffentlichungSpaetestens (feiertage : List Datum) (angebotsbeginn : Datum) : Datum :=
  vorigerArbeitstag feiertage 14 angebotsbeginn

/-- Der Prospekt wurde rechtzeitig veröffentlicht: am letzten Bankarbeitstag vor dem Angebotsbeginn oder früher (§ 8 Abs 2). -/
def veroeffentlichungRechtzeitig (feiertage : List Datum) (veroeffentlichung angebotsbeginn : Datum) : Bool :=
  Datum.le veroeffentlichung (veroeffentlichungSpaetestens feiertage angebotsbeginn)

/-- Letzter Tag, an dem ein gebilligter Prospekt für öffentliche Angebote gilt: zwölf Monate nach der Billigung (§ 7 Abs 6, ab 2027); bis 2026 nennt das Gesetz keine Dauer (`none`). -/
def gueltigBis (f : Fassung) (billigung : Datum) : Option Datum :=
  match f with
  | .stand2026 => none
  | .ab2027 => some (Datum.plusMonate billigung 12)

/-- Ob das Zurückziehen nach einem Nachtrag möglich ist und bis wann (§ 6 Abs 2). Ehrlicher Ergebnistyp: „kein Recht“ ist nicht „Frist 0“. -/
inductive Zurueckziehen where
  /-- Der Anleger hatte sich nicht schon vor der Veröffentlichung des Nachtrags verpflichtet. -/
  | keinRecht
  /-- Zurückziehen bis zu diesem Tag (letzter Arbeitstag der Frist). -/
  | bis (tag : Datum)
  deriving DecidableEq, Repr

/-- Zurückziehen nach einem Nachtrag: zwei Arbeitstage, für Verbraucher sieben Arbeitstage ab Veröffentlichung des Nachtrags (§ 6 Abs 2; beide Fassungen gleich).
    Der erste Bool-Parameter (verpflichtet vor Veröffentlichung): Der Anleger hat sich verpflichtet, nachdem der Nachtragsumstand eingetreten ist, aber bevor der Nachtrag veröffentlicht wurde. -/
def zurueckziehen (feiertage : List Datum) (verpflichtetVorVeroeffentlichung verbraucher : Bool) (veroeffentlichung : Datum) : Zurueckziehen :=
  if verpflichtetVorVeroeffentlichung then .bis (plusArbeitstage feiertage (if verbraucher then 7 else 2) veroeffentlichung) else .keinRecht

/-- Rücktritt des Verbrauchers bei prospektpflichtigem Angebot ohne vorhergehende Veröffentlichung (§ 21 Abs 1, 4). Ehrlicher Ergebnistyp: ohne Veröffentlichung läuft keine Frist. -/
inductive Ruecktritt where
  /-- Kein Verbraucher oder der Prospekt wurde vorher veröffentlicht: § 21 Abs 1 greift nicht. -/
  | keinRecht
  /-- Das Recht besteht, die Frist läuft nicht, weil der Prospekt noch nicht veröffentlicht wurde. -/
  | offen
  /-- Das Recht besteht und erlischt mit Ablauf dieses Tages (eine Woche nach dem Tag der Veröffentlichung). -/
  | bis (tag : Datum)
  deriving DecidableEq, Repr

/-- Rücktritt nach § 21 Abs 1 und 4: der zweite Bool-Parameter: prospektpflichtiges Angebot ohne vorhergehende Veröffentlichung; `veroeffentlicht`: Tag der späteren Veröffentlichung, falls geschehen. -/
def ruecktritt (verbraucher ohneVorherigeVeroeffentlichung : Bool) (veroeffentlicht : Option Datum) : Ruecktritt :=
  if verbraucher && ohneVorherigeVeroeffentlichung then
    match veroeffentlicht with
    | none => .offen
    | some d => .bis (Datum.plusTage d 7)
  else .keinRecht

/-- Die Rücktrittserklärung am Tag `absendung` ist rechtzeitig (§ 21 Abs 3: Absenden genügt). -/
def ruecktrittRechtzeitig (r : Ruecktritt) (absendung : Datum) : Bool :=
  match r with
  | .keinRecht => false
  | .offen => true
  | .bis d => Datum.le absendung d

/-- Haftet der Prospektkontrollor nach § 22 Abs 1 Z 3 (nur bei grobem Verschulden, nur bis 31. 12. 2026; ab 1. 1. 2027 ist Z 3 aufgehoben). `false` heißt nur: nicht nach Z 3;
    andere Ansprüche (§ 22 Abs 8, allgemeines Schadenersatzrecht) bleiben unberührt. -/
def kontrollorHaftet (f : Fassung) (grobesVerschulden : Bool) : Bool :=
  match f with
  | .stand2026 => grobesVerschulden
  | .ab2027 => false

/-- Die Obergrenze der Haftung gegenüber einem Anleger nach § 22 Abs 6. -/
inductive Obergrenze where
  /-- Höchstens dieser Betrag in Cent: Erwerbspreis zuzüglich Spesen und Zinsen. -/
  | hoechstens (cent : Nat)
  /-- Bei Vorsatz greift die Grenze des § 22 Abs 6 nicht. -/
  | keineGrenzeNachAbs6
  deriving DecidableEq, Repr

/-- Obergrenze nach § 22 Abs 6: ohne Vorsatz Erwerbspreis plus Spesen plus Zinsen ab Zahlung (alles in Cent). -/
def haftungsobergrenze (vorsatz : Bool) (erwerbspreisCent spesenCent zinsenCent : Nat) : Obergrenze :=
  if vorsatz then .keineGrenzeNachAbs6 else .hoechstens (erwerbspreisCent + spesenCent + zinsenCent)

/-- Der Ersatzbetrag in Cent: der Schaden, höchstens die Obergrenze (die Höhe des Schadens ist eine Angabe des Aufrufers). -/
def ersatzbetrag (schadenCent : Nat) : Obergrenze → Nat
  | .hoechstens c => min schadenCent c
  | .keineGrenzeNachAbs6 => schadenCent

/-- § 22 Abs 7: Ist der Anspruch noch rechtzeitig gerichtlich geltend gemacht (`klage`: Tag, an dem die Klage bei Gericht einlangt)? Die zehn Jahre nach Beendigung des prospektpflichtigen Angebots enden am Tag gleicher Zahl; fällt er auf einen Samstag, Sonntag oder Feiertag, genügt der nächste Werktag, am Karfreitag ist das `offen` (`Grundlagen.MaterielleFrist`, Folgerung). `hemmungBehauptet`: Ist eine Hemmung oder Unterbrechung der Präklusivfrist behauptet, ist nach der Frist `offen`, was sonst `nein` wäre. -/
def rechtzeitigGeltendGemacht (k : Fristkalender) (angebotsende klage : Datum) (hemmungBehauptet : Bool) : Wertung :=
  inFristMitHemmung k (Datum.plusJahre angebotsende 10) klage hemmungBehauptet

/-! ## Sätze -/

/-- Bis 2026 nennt das KMG für die Entscheidung über den Prospekt keine Frist; ausgewiesen: entfaltet `prospektFrist`. -/
theorem stand2026_keine_frist (e : Bool) : prospektFrist .stand2026 e = none := rfl

/-- Ab 2027 gibt es eine Frist: zehn Arbeitstage, bei einem ersten Emittenten 20; ausgewiesen: entfaltet `prospektFrist`. -/
theorem ab2027_hat_frist (e : Bool) : (prospektFrist .ab2027 e).isSome = true := by
  cases e <;> rfl

/-- Der Emittent, der noch keine Veranlagungen angeboten hat, hat die doppelte Frist (§ 7 Abs 2). -/
theorem erstemission_doppelte_frist : prospektFrist .ab2027 true = some (2 * 10) ∧ prospektFrist .ab2027 false = some 10 := by
  decide

/-- Die Entscheidung über den Nachtrag kommt ab 2027 schneller: fünf statt sieben Arbeitstage; ausgewiesen: entfaltet `nachtragFrist`. -/
theorem nachtrag_frist_kuerzer : nachtragFrist .ab2027 < nachtragFrist .stand2026 := by decide

/-- Eine Gültigkeitsdauer von zwölf Monaten gibt es nur ab 2027; ausgewiesen: entfaltet `gueltigBis`. -/
theorem gueltigkeit_nur_ab2027 (b : Datum) : gueltigBis .stand2026 b = none ∧ gueltigBis .ab2027 b = some (Datum.plusMonate b 12) :=
  ⟨rfl, rfl⟩

/-- Die Haftung des Prospektkontrollors nach Z 3 gibt es nur bis 2026, auch bei grobem Verschulden nicht mehr ab 2027; ausgewiesen: entfaltet `kontrollorHaftet`. -/
theorem kontrollor_haftet_nur_bis_2026 :
    kontrollorHaftet .stand2026 true = true ∧ kontrollorHaftet .stand2026 false = false ∧ ∀ g, kontrollorHaftet .ab2027 g = false := by
  refine ⟨rfl, rfl, fun g => rfl⟩

/-- Beginnt das Angebot am Montag, 8. Februar 2027, muss der Prospekt spätestens am Freitag, 5. Februar 2027, veröffentlicht sein (ohne Feiertage); am Tag des Angebotsbeginns ist es zu spät. -/
theorem veroeffentlichung_rechtzeitig :
    veroeffentlichungSpaetestens [] ⟨2027, 2, 8⟩ = ⟨2027, 2, 5⟩ ∧
    veroeffentlichungRechtzeitig [] ⟨2027, 2, 5⟩ ⟨2027, 2, 8⟩ = true ∧
    veroeffentlichungRechtzeitig [] ⟨2027, 2, 8⟩ ⟨2027, 2, 8⟩ = false := by
  decide

/-- Ein Feiertag davor verschiebt den letzten Veröffentlichungstag: Beginnt das Angebot am Mittwoch, 9. Dezember 2026, und ist der 8. Dezember Feiertag, muss der Prospekt am Montag, 7. Dezember 2026, vorliegen. -/
theorem veroeffentlichung_mit_feiertag :
    veroeffentlichungSpaetestens [⟨2026, 12, 8⟩] ⟨2026, 12, 9⟩ = ⟨2026, 12, 7⟩ := by
  decide

set_option maxRecDepth 8192 in
/-- Ohne vorhergehende Veröffentlichung des Prospekts hat ein Verbraucher eine Woche nach der späteren Veröffentlichung Zeit zum Rücktritt (Veröffentlichung am 1. März 2027, letzter Tag der 8. März 2027). -/
theorem ruecktritt_ohne_prospekt :
    ruecktritt true true (some ⟨2027, 3, 1⟩) = .bis ⟨2027, 3, 8⟩ ∧
    ruecktrittRechtzeitig (.bis ⟨2027, 3, 8⟩) ⟨2027, 3, 8⟩ = true ∧
    ruecktrittRechtzeitig (.bis ⟨2027, 3, 8⟩) ⟨2027, 3, 9⟩ = false := by
  decide

/-- Solange der Prospekt nicht veröffentlicht ist, läuft die Frist des Rücktritts nicht, und jede Rücktrittserklärung ist rechtzeitig. -/
theorem ruecktritt_offen_ohne_veroeffentlichung (d : Datum) :
    ruecktritt true true none = .offen ∧ ruecktrittRechtzeitig .offen d = true :=
  ⟨rfl, rfl⟩

/-- Wer kein Verbraucher ist oder wem der Prospekt vorher vorlag, hat kein Rücktrittsrecht nach § 21 Abs 1 (und seine Erklärung ist nie rechtzeitig). -/
theorem ruecktritt_nur_verbraucher_ohne_prospekt (o : Option Datum) (d : Datum) :
    ruecktrittRechtzeitig (ruecktritt false true o) d = false ∧ ruecktrittRechtzeitig (ruecktritt true false o) d = false := by
  constructor <;> simp [ruecktritt, ruecktrittRechtzeitig]

/-- Zurückziehen nach dem Nachtrag: Veröffentlichung am Montag, 1. Februar 2027: zwei Arbeitstage bis 3. Februar, für Verbraucher sieben Arbeitstage bis 10. Februar; wer sich erst nach Veröffentlichung verpflichtet hat, hat dieses Recht nicht. -/
theorem zurueckziehen_sieben_arbeitstage :
    zurueckziehen [] true false ⟨2027, 2, 1⟩ = .bis ⟨2027, 2, 3⟩ ∧
    zurueckziehen [] true true ⟨2027, 2, 1⟩ = .bis ⟨2027, 2, 10⟩ ∧
    zurueckziehen [] false true ⟨2027, 2, 1⟩ = .keinRecht := by
  decide

/-- Ohne Vorsatz ist der Ersatz nie höher als Erwerbspreis plus Spesen plus Zinsen (§ 22 Abs 6). -/
theorem ersatz_ohne_vorsatz_hoechstens_erwerbspreis (schaden preis spesen zinsen : Nat) :
    ersatzbetrag schaden (haftungsobergrenze false preis spesen zinsen) ≤ preis + spesen + zinsen := by
  simp [ersatzbetrag, haftungsobergrenze, Nat.min_le_right]

/-- Der Ersatz ist nie höher als der Schaden. -/
theorem ersatz_le_schaden (schaden : Nat) (o : Obergrenze) : ersatzbetrag schaden o ≤ schaden := by
  cases o with
  | hoechstens c => exact Nat.min_le_left _ _
  | keineGrenzeNachAbs6 => exact Nat.le_refl _

/-- Bei Vorsatz greift die Grenze des § 22 Abs 6 nicht: Ersatz ist der ganze Schaden; ausgewiesen: entfaltet `haftungsobergrenze` und `ersatzbetrag`. -/
theorem vorsatz_keine_grenze (schaden preis spesen zinsen : Nat) :
    ersatzbetrag schaden (haftungsobergrenze true preis spesen zinsen) = schaden := rfl

/-! ## Beispiele (fiktive Zahlen); jeder Ausgang jeder Entscheidungsfunktion wird erreicht -/

set_option maxRecDepth 8192 in
/-- Entscheidungsfrist der FMA ab 2027: Vorlage am Montag, 11. Jänner 2027, zehn Arbeitstage (25. Jänner), bei einem ersten Emittenten 20 (8. Februar). Bis 2026 gibt es keine Frist. -/
theorem beispiel_frist_2027 :
    prospektEntscheidungSpaetestens [] .ab2027 false ⟨2027, 1, 11⟩ = some ⟨2027, 1, 25⟩ ∧
    prospektEntscheidungSpaetestens [] .ab2027 true ⟨2027, 1, 11⟩ = some ⟨2027, 2, 8⟩ ∧
    prospektEntscheidungSpaetestens [] .stand2026 false ⟨2026, 12, 7⟩ = none := by
  decide

/-- Nachtrag 2026: Vorlage am Montag, 7. Dezember 2026, sieben Arbeitstage ohne den Feiertag am 8. Dezember: spätestens am 17. Dezember 2026. -/
theorem beispiel_nachtrag_2026 :
    nachtragEntscheidungSpaetestens [⟨2026, 12, 8⟩] .stand2026 ⟨2026, 12, 7⟩ = ⟨2026, 12, 17⟩ := by
  decide

/-- Nachtrag 2027: Vorlage am Montag, 11. Jänner 2027, fünf Arbeitstage: spätestens am 18. Jänner 2027. -/
theorem beispiel_nachtrag_2027 :
    nachtragEntscheidungSpaetestens [] .ab2027 ⟨2027, 1, 11⟩ = ⟨2027, 1, 18⟩ := by
  decide

/-- Gültigkeit des Prospekts: Billigung am 15. Jänner 2027, letzter Tag 15. Jänner 2028; bei Billigung am 29. Februar 2028 endet sie (Klemmregel) am 28. Februar 2029. -/
example : gueltigBis .ab2027 ⟨2027, 1, 15⟩ = some ⟨2028, 1, 15⟩ ∧ gueltigBis .ab2027 ⟨2028, 2, 29⟩ = some ⟨2029, 2, 28⟩ := by decide

/-- Beide Prüfstellen werden erreicht. -/
example : pruefstelle .stand2026 = .prospektkontrollor ∧ pruefstelle .ab2027 = .fma := by decide

/-- Haftung: Erwerbspreis 10 000 Euro, Spesen 300 Euro, Zinsen 400 Euro, Schaden 15 000 Euro: ohne Vorsatz 10 700 Euro Ersatz, bei Vorsatz 15 000 Euro. -/
example : ersatzbetrag 1500000 (haftungsobergrenze false 1000000 30000 40000) = 1070000 ∧
    ersatzbetrag 1500000 (haftungsobergrenze true 1000000 30000 40000) = 1500000 := by decide

/-- Der Prospektkontrollor haftet 2026 bei grobem Verschulden, ab 2027 nie nach Z 3 (siehe `kontrollor_haftet_nur_bis_2026`). -/
example : kontrollorHaftet .stand2026 true = true ∧ kontrollorHaftet .ab2027 true = false := by decide

/-- Zehn-Jahres-Frist der Haftung: Angebot endet am 30. Juni 2027, Klage am Dienstag, 30. Juni 2037, noch rechtzeitig, am 1. Juli 2037 nicht, mit behaupteter Hemmung `offen`. Angebot endet am 9. Mai 2027, Ende am Samstag, 9. Mai 2037: Klage am Montag, 11. Mai, rechtzeitig, am 12. nicht. Angebot endet am 3. April 2027, Ende am Karfreitag, 3. April 2037: am Dienstag nach Ostern `offen`, am Mittwoch nicht. -/
theorem haftungsfrist_beispiele :
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 6, 30⟩ ⟨2037, 6, 30⟩ false = .ja ∧
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 6, 30⟩ ⟨2037, 7, 1⟩ false = .nein ∧
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 6, 30⟩ ⟨2037, 7, 1⟩ true = .offen ∧
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2037, 5, 11⟩ false = .ja ∧
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 5, 9⟩ ⟨2037, 5, 12⟩ false = .nein ∧
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 4, 3⟩ ⟨2037, 4, 7⟩ false = .offen ∧
    rechtzeitigGeltendGemacht (argKalender .offen) ⟨2027, 4, 3⟩ ⟨2037, 4, 8⟩ false = .nein := by
  decide +kernel

end AustrianLawLean.KMG.Prospektverfahren
