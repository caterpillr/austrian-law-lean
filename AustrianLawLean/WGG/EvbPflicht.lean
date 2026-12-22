import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.MRG.Verfahren

/-!
# Pflicht, Kosten, Rückforderung und Übertragung der Erhaltungs- und Verbesserungsbeiträge (§ 14d WGG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, WGG (Gesetzesnummer `10011509`): § 14d (`NOR40268885`).

Zitierte Absätze des § 39 WGG: Dokument `NOR40268886`, nur einzeln zitiert, nicht als Ganzes modelliert.

Zitate:
* **§ 14d WGG:**
  * § 14d Abs 1 Satz 1 WGG: „Die Bauvereinigung hat im Interesse einer laufenden Erhaltung sowie einer rechtzeitigen und vorausschauenden Sicherstellung der Finanzierung der Kosten der jeweils erkennbaren und in absehbarer Zeit notwendig werdenden Erhaltungsarbeiten sowie von nützlichen Verbesserungsarbeiten die Entrichtung eines Erhaltungs- und Verbesserungsbeitrages zu verlangen, sofern der Miet- oder sonstige Nutzungsgegenstand in einem Gebäude gelegen ist, für das die Baubehörde den Abbruch weder bewilligt noch aufgetragen hat.“
  * § 14d Abs 1 Satz 2 WGG: „Bei Verwendung eigenen oder fremden Kapitals gelten Verzinsung und Geldbeschaffungskosten als Kosten der Erhaltungs- und Verbesserungsarbeiten.“
  * § 14d Abs 1a Satz 1 WGG: „Kosten gemäß Abs. 1 sind auch die der Erhaltung und Verbesserung gewidmeten (§ 19a Abs. 2 lit. e) angemessenen Beiträge zur Rücklage gemäß § 31 Abs. 1 WEG 2002 sowie die Beträge, die die Bauvereinigung als Vermieter für die Erstellung eines Energieausweises nach § 2 Z 3 EAVG 2012 für das gesamte Gebäude aufgewendet hat.“
  * § 14d Abs 1a Satz 2 WGG: „Im Hinblick auf die Einsichts- und Kopierrechte der Mieter und sonstigen Nutzungsberechtigten ist § 19 Abs. 1 und 2 sinngemäß anzuwenden.“
  * § 14d Abs 4 Satz 2 WGG: „Zur Rückforderung des nicht verbrauchten Erhaltungs- und Verbesserungsbeitrages (samt Verzinsung) ist der Mieter oder sonstige Nutzungsberechtigte berechtigt, der im Zeitpunkt der Fälligkeit dieses Anspruchs Mieter oder Nutzungsberechtigter der Wohnung oder des sonstigen Mietgegenstandes ist.“
  * § 14d Abs 5 Satz 1 WGG: „Mit Abgabe der Erklärung gemäß § 15e Abs. 3 erwirbt der Mieter oder sonstige Nutzungsberechtigte bei erstmaliger Wohnungseigentumsbegründung einen Anspruch auf Übertragung aller der zum Zeitpunkt der Abrechnung nach § 19b nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge im Ausmaß von 60 vH in die Rücklage gemäß § 31 WEG 2002. Bei nachträglichem Wohnungseigentumserwerb sind 60 vH der auf den jeweiligen Miet- oder sonstigen Nutzungsgegenstand entfallenden, zum Zeitpunkt der Abrechnung nach § 19c nicht verbrauchten Erhaltungs- und Verbesserungsbeiträge zahlungsmindernd zu berücksichtigen.“
  * § 14d Abs 5 Satz 2 WGG: „Soweit gegen die Abrechnungen gemäß § 19b (Schlussabrechnung bei nachträglicher Wohnungseigentumsbegründung) und § 19c (Zwischenabrechnung bei nachträglichem Wohnungseigentumserwerb) nicht binnen sechs Monaten ab Legung vom erwerbenden Mieter oder sonstigen Nutzungsberechtigten begründete Einwendungen gerichtlich erhoben werden, gelten die Abrechnung sowie die Höhe der in die Rücklage gemäß § 31 WEG 2002 zu übertragenden, nicht verbrauchten bzw. die Höhe der zahlungsmindernd zu berücksichtigenden Erhaltungs- und Verbesserungsbeiträge als endgültig geprüft und anerkannt.“
* **§ 39 Abs 19 Satz 1 WGG:** „Die bis zum 31. Dezember 1993 gemäß § 14 Abs. 1 Z 5 im Entgelt angerechneten Beträge gelten mit 1. Jänner 1994 als zu diesem Zeitpunkt eingehobene, aber nicht rückzahlbare Erhaltungs- und Verbesserungsbeiträge nach § 14d.“
* **§ 39 Abs 19 Satz 2 WGG:** „Die für den Monat Dezember 1993 zulässigen Beträge zur Bildung einer Rückstellung zur ordnungsgemäßen Erhaltung und für in absehbarer Zeit vorzunehmende nützliche Verbesserungen gemäß § 14 Abs. 1 Z 5 und § 39 Abs. 8 gelten ab 1. Jänner 1994 als vorgeschriebene und nicht rückzahlbare Erhaltungs- und Verbesserungsbeiträge.“
* **§ 39 Abs 19 Satz 3 WGG:** „Gleiches gilt für Vereinbarungen oder gerichtliche Entscheidungen gemäß § 14 Abs. 2 bis 5 für den vereinbarten oder festgesetzten Erhöhungsbeitrag, jedoch nur auf die Dauer des Erhöhungszeitraumes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026: ‚WGG §14d‘ (RIS Justiz, 13 Treffer, erste 10 gelesen). VwGH und VfGH nicht abgefragt. Die Höhe und die Rückerstattung nach Abs 2 und 4 rechnet `WGG.Entgelt` (RS0133453).

* OGH **RS0070577** (`ECLI:AT:OGH0002:1987:RS0070577`, 5Ob117/86; zuletzt 2023-10-05): »Die primäre Beurteilung dieser objektiv bezogenen Voraussetzungen soll zunächst dem Vermieter überlassen sein« (Einhebung; die Erforderlichkeit ist hier keine Eingabe, der Text verlangt die Einhebung).
* OGH **RS0107479** (`ECLI:AT:OGH0002:1997:RS0107479`, 5Ob2420/96k): »Der Anspruch auf Rückzahlung von Erhaltungsbeiträgen und Verbesserungsbeiträgen ist nach § 22 Abs 1 Z 11 WGG im besonderen Außerstreitverfahren durchzusetzen.« (Verfahren: `WGG.BezirksgerichtsVerfahren22`).

Zu früheren Fassungen des § 14d, hier nicht gerechnet: **RS0133334** (Anwendung des Abs 4 idF WRN 1999 nur bei Neuvorschreibung), **RS0127759** (Angaben bei Einhebung über der Grundstufe, Abs 4 letzter Satz aF), **RS0110098** (Form der Verpflichtungserklärung aF), **RS0107478** (Abs 8 aF, Jahresabrechnung).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* Abs 1 Satz 1 verlangt die Einhebung, ‚sofern‘ die Baubehörde den Abbruch weder bewilligt noch aufgetragen hat; was bei Abbruch gilt, sagt der Satz nicht.
* Abs 5 Satz 2 zählt die Frist ‚ab Legung‘, ohne eine Verschiebung an freien Tagen zu nennen; das Modell rechnet beide Regeln des Verfahrens (`MRG.Verfahren.endeZpoOderZivil`), bei Divergenz offen.
* Abs 5 Satz 1 nennt die Abrechnung nach § 19b bei erstmaliger Begründung, der zweite Satz desselben Schlüssels die Zahlungsminderung beim nachträglichen Erwerb; die Anrechnung steht in `WGG.Eigentum.evbAnrechnung`.

## Befunde

* **Pflicht ohne Abbruch (`pflicht_faelle`):** Ohne Abbruchbewilligung und -auftrag besteht die Pflicht; sonst sagt der Satz nichts.
* **60 vH (`uebertragung_sechzig`):** 60 vH der zum Zeitpunkt der Abrechnung nicht verbrauchten Beiträge gehen bei erstmaliger Begründung in die Rücklage nach § 31 WEG 2002.
* **Sechs Monate (`einwendungsfrist_grenzen`):** Ohne rechtzeitige Einwendung gelten Abrechnung und Betrag als anerkannt.

**Annahmen:** Geld in Cent, abgerundet. Abs 1a und 3 bis 5 gelten idF BGBl. I Nr. 157/2015 seit 1. Jänner 2016 (Art. 4 Abs 1q); Abs 5 idF 157/2015 nach § 39 Abs 34 nur bei Antrag oder Angebot nach dem 31. Dezember 2015 (`WGG.Eigentum.evbAnrechnung`) und idF 85/2019 auch auf schon anhängige Verfahren (§ 39 Abs 36 Satz 3). Die Übertragung in die Rücklage rechnet das Modell ohne diese Zeitprüfung: Der Aufrufer prüft sie. § 39 Abs 33 (Rückerstattung der bis 30. Juni 2016 eingehobenen Beiträge) ist in `WGG.Entgelt` (RS0133453) berücksichtigt.

## Mutationstest

`tools/mutiere.py -j 1`, 22. Dezember 2026, nur die nach dem Review geänderten Definitionen (`anerkannt`, `rueckzahlbar39Abs19`): 13 gültig, 13 getötet, 0 überlebt.

## Nicht modelliert

@nicht-modelliert p14d/abs1a/satz2: Verweis auf § 19 Abs 1 und 2 (Einsicht und Kopien, siehe `WGG.Jahresabrechnung`); keine eigene Regel.
@nicht-modelliert p14d/abs3/satz1: Verordnungsermächtigung an den Bundesminister ohne prüfbare Voraussetzung.
@nicht-modelliert p14d/abs3/satz2: Anhörung der Revisionsverbände im Verordnungsverfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14d Abs 1, 1a, 4, 5 WGG, OGH RS0070577, RS0107479 | `pflicht_faelle`, `kosten_mit_kapital`, `uebertragung_sechzig`, `einwendungsfrist_grenzen`

namespace AustrianLawLean.WGG.EvbPflicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender argKalender)
open AustrianLawLean.MRG.Verfahren (endeZpoOderZivil)

/-! ## § 14d Abs 1 und 1a: Pflicht und Kosten -/

/-- § 14d Abs 1 Satz 1: Die Bauvereinigung hat den Beitrag zu verlangen, wenn die Baubehörde den Abbruch weder bewilligt noch
    aufgetragen hat; sonst sagt der Satz nichts.

    @key p14d/abs1/satz1 -/
def einhebungspflicht (abbruchBewilligt abbruchAufgetragen : Bool) : Wertung :=
  if !abbruchBewilligt && !abbruchAufgetragen then .ja else .offen

/-- § 14d Abs 1 Satz 2 mit Abs 1a Satz 1: Kosten in Cent: die Arbeiten, bei Kapitaleinsatz Verzinsung und Geldbeschaffung, die
    Beiträge zur Rücklage nach § 31 Abs 1 WEG 2002, soweit angemessen und der Erhaltung und Verbesserung gewidmet, und die für den
    Energieausweis des gesamten Gebäudes als Vermieter aufgewendeten Beträge. Annahme: Bei Wohnungseigentum, das vor dem 1. Jänner
    2007 begründet wurde, gilt Abs 1a erst ab diesem Tag (§ 39 Abs 31 lit a).

    @key p14d/abs1/satz2 p14d/abs1a/satz1 -/
def erhaltungskosten (arbeitenCent : Nat) (kapitalVerwendet : Bool) (zinsenCent beschaffungCent ruecklagenbeitragCent : Nat)
    (ruecklageGewidmetUndAngemessen : Bool) (energieausweisCent : Nat) : Nat :=
  arbeitenCent + (if kapitalVerwendet then zinsenCent + beschaffungCent else 0) +
    (if ruecklageGewidmetUndAngemessen then ruecklagenbeitragCent else 0) + energieausweisCent

theorem pflicht_faelle :
    einhebungspflicht false false = .ja ∧ einhebungspflicht true false = .offen ∧ einhebungspflicht false true = .offen := by decide

theorem kosten_mit_kapital :
    erhaltungskosten 1000 true 50 10 200 true 30 = 1290 ∧ erhaltungskosten 1000 false 50 10 200 true 30 = 1230 ∧
    erhaltungskosten 1000 true 50 10 200 false 30 = 1090 := by decide

/-! ## § 14d Abs 4 Satz 2: wer zurückfordern kann -/

/-- § 14d Abs 4 Satz 2: Zur Rückforderung ist berechtigt, wer im Zeitpunkt der Fälligkeit Mieter oder Nutzungsberechtigter ist; für
    andere sagt der Satz nichts.

    @key p14d/abs4/satz2 -/
def rueckforderungsberechtigt (mieterBeiFaelligkeit : Bool) : Wertung := if mieterBeiFaelligkeit then .ja else .offen

/-- § 39 Abs 19: Nicht rückzahlbar sind die bis zum 31. Dezember 1993 angerechneten Beträge (Satz 1) und die ab 1. Jänner 1994 als
    vorgeschrieben geltenden (`wieDezember1993`); für andere sagt der Absatz nichts.

    Lesart zu `wieDezember1993`: Ein ab 1994 eingehobener Betrag ist nicht rückzahlbar, soweit er dem für Dezember 1993 zulässigen
    Rückstellungsbetrag (Satz 2) oder dem nach § 14 Abs 2 bis 5 vereinbarten oder festgesetzten Erhöhungsbeitrag während des
    Erhöhungszeitraums (Satz 3) entspricht. Gegenlesart: Die Sätze 2 und 3 ordnen nur die Überleitung der Einhebung an und lassen
    spätere Einhebungen beim Rückzahlungsrecht des § 14d. Ob der Betrag dazu gehört, ist Eingabe.

    @key p39/abs19/satz1 p39/abs19/satz2 p39/abs19/satz3 -/
def rueckzahlbar39Abs19 (angerechnetAm : Datum) (wieDezember1993 : Bool) : Wertung :=
  if Datum.le angerechnetAm ⟨1993, 12, 31⟩ || wieDezember1993 then .nein else .offen

theorem rueckforderung_grenzen :
    rueckforderungsberechtigt true = .ja ∧ rueckforderungsberechtigt false = .offen ∧
    rueckzahlbar39Abs19 ⟨1993, 12, 31⟩ false = .nein ∧ rueckzahlbar39Abs19 ⟨1994, 1, 1⟩ false = .offen ∧
    rueckzahlbar39Abs19 ⟨1994, 1, 1⟩ true = .nein := by decide

/-! ## § 14d Abs 5: Übertragung in die Rücklage und Einwendungen -/

/-- § 14d Abs 5 Satz 1: Bei erstmaliger Begründung von Wohnungseigentum erwirbt der Nutzer mit der Erklärung nach § 15e Abs 3 den
    Anspruch auf Übertragung von 60 vH der zum Zeitpunkt der Abrechnung nach § 19b nicht verbrauchten Beiträge in die Rücklage nach
    § 31 WEG 2002 (abgerundet); ohne Erklärung oder Begründung nennt der Satz keinen Anspruch.

    @key p14d/abs5/satz1 -/
def uebertragungInRuecklage (erklaerung15e3 erstmaligeBegruendung : Bool) (nichtVerbrauchtCent : Nat) : Option Nat :=
  if erklaerung15e3 && erstmaligeBegruendung then some (nichtVerbrauchtCent * 60 / 100) else none

theorem uebertragung_sechzig :
    uebertragungInRuecklage true true 1000 = some 600 ∧ uebertragungInRuecklage true true 1001 = some 600 ∧
    uebertragungInRuecklage false true 1000 = none ∧ uebertragungInRuecklage true false 1000 = none := by decide

/-- § 14d Abs 5 Satz 2: Ende der Frist für begründete gerichtliche Einwendungen: sechs Monate ab Legung der Abrechnung (Verfahrens-
    oder Zivilrechtsregel, offen bei Divergenz).

    @key p14d/abs5/satz2 -/
def einwendungsEnde (k : Fristkalender) (legung : Datum) : Ende := endeZpoOderZivil k (Datum.plusMonate legung 6)

/-- § 14d Abs 5 Satz 2: Gelten Abrechnung und Betrag als endgültig geprüft und anerkannt? ‚Soweit‘ nicht binnen der Frist
    begründete Einwendungen gerichtlich erhoben werden: Die Eingaben betreffen den geprüften Teil; für nicht angefochtene Teile ist
    `einwendung` `none`. `einwendung` ist der Tag der gerichtlichen Erhebung, `begruendet` die Wertung darüber. Vor Fristablauf ist
    nichts anerkannt; ob die Frist abgelaufen oder die Erhebung rechtzeitig ist, kann offen sein.

    § 39 Abs 31 lit b verlängert die Frist des § 19 Abs 1 letzter Satz (`WGG.Jahresabrechnung`) für die Schlussabrechnung bis
    31. Dezember 2006 (zu legen bis 30. Juni 2007). Diesen Absatz trifft das nicht: Er gilt idF BGBl. I Nr. 157/2015 nach § 39
    Abs 34 nur für Anträge und Angebote nach dem 31. Dezember 2015. Deshalb hat die Funktion keine verlängerte Frist. -/
def anerkannt (k : Fristkalender) (legung : Datum) (einwendung : Option Datum) (begruendet : Wertung) (heute : Datum) : Wertung :=
  let ende := einwendungsEnde k legung
  let abgelaufen := Wertung.nicht (ende.rechtzeitig (Datum.toTag heute))
  match einwendung with
  | none => abgelaufen
  | some e => Wertung.und abgelaufen (Wertung.nicht (Wertung.und (ende.rechtzeitig (Datum.toTag e)) begruendet))

theorem einwendungsfrist_grenzen :
    (einwendungsEnde argKalender ⟨2026, 3, 2⟩).rechtzeitig (Datum.toTag ⟨2026, 9, 2⟩) = .ja ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ none .offen ⟨2026, 9, 2⟩ = .nein ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ none .offen ⟨2026, 9, 3⟩ = .ja ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩) .ja ⟨2026, 12, 1⟩ = .nein ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩) .nein ⟨2026, 12, 1⟩ = .ja ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩) .offen ⟨2026, 12, 1⟩ = .offen ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 9, 3⟩) .ja ⟨2026, 12, 1⟩ = .ja ∧
    anerkannt argKalender ⟨2026, 3, 2⟩ (some ⟨2026, 9, 2⟩) .nein ⟨2026, 9, 2⟩ = .nein := by decide +kernel

end AustrianLawLean.WGG.EvbPflicht
