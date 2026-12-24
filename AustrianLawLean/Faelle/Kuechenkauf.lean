import AustrianLawLean.KSchG.Geltungsbereich
import AustrianLawLean.KSchG.RuecktrittFristende
import AustrianLawLean.KSchG.Klauseln
import AustrianLawLean.KSchG.Wiederkehrend
import AustrianLawLean.KSchG.Gerichtsstand

/-!
# Fall 4.6: Die Küche von der Werbefahrt

## Sachverhalt

Anna Huber, angestellte Lehrerin in Graz, fährt an einem Samstag mit einem kostenlosen Bus einer
Werbefahrt in das Wiener Küchenstudio und kauft dort eine Küche um 12 000 Euro (Samstag, 5. Dezember 2026, Tag 0). Der Verkäufer
hat ihr gesagt, ihre Bank werde den Kredit dafür „sicher“ bewilligen. Eine Urkunde mit einer Belehrung über
ein Rücktrittsrecht bekommt sie nicht. Am Tag 10 (15. Dezember 2026) lehnt die Bank den Kredit ab; eine schriftliche
Belehrung über ein Rücktrittsrecht hat Anna nie erhalten. Die Küche wird am Tag 60 (Mittwoch, 3. Februar 2027) geliefert und bezahlt.
Vorher hat das Studio ihre Wohnung ausgemessen und ihr dafür als Kostenvoranschlag 150 Euro verrechnet,
ohne sie vorher auf diese Zahlungspflicht hinzuweisen. In den Allgemeinen Geschäftsbedingungen stehen
Verzugszinsen von 14 Prozent bei einem Vertragszins von 8 Prozent, ein Ausschluss der Haftung auch für
grob fahrlässig verursachte Sachschäden, eine Schiedsklausel, ein Gewährleistungsausschluss und Wien als
Erfüllungsort und Gerichtsstand. Daneben hat Anna im Studio ein Kochboxen-Abo (monatliche Lieferung,
monatliche Zahlung, unbestimmte Zeit) abgeschlossen, das sie im Monat 14 kündigt.

Kann Anna vom Kaufvertrag zurücktreten (und bis wann)? Was ist von den Klauseln zu halten? Wo kann das
Studio sie klagen? Muss sie das Entgelt für den Kostenvoranschlag zahlen? Wann endet das Abo?

## Was der Fall zeigt

* **Verbrauchergeschäft:** Das Studio ist Unternehmer, Anna Verbraucherin (§ 1 KSchG;
  `anna_und_studio`).
* **Zwei Rücktrittsrechte nebeneinander:** Wegen der Werbefahrt in die Geschäftsräume hat Anna ein Rücktrittsrecht
  nach § 3 Abs 2 KSchG; weil ihr keine Urkunde mit Belehrung ausgefolgt wurde, läuft die lange Frist von zwölf
  Monaten und 14 Tagen, nicht die Frist von 14 Tagen. Weil die Küche eine Ware ist und am Tag 60
  geliefert wird, beginnt sie mit der Lieferung (§ 3 Abs 1 Satz 3 und 4): im Modell 60 + 379 = Tag 439
  (`ruecktritt_werbefahrt`). Hätte das
  Studio die Urkunde am Tag 100 nachgeholt, wäre die Frist am Tag 114 abgelaufen
  (`nachholung_der_urkunde`). Zusätzlich: der ausgebliebene Kredit ist ein Umstand nach § 3a Abs 1 und 2 Z 4;
  weil Anna nie schriftlich belehrt wurde, läuft die Wochenfrist nicht, das Recht erlischt aber einen Monat nach
  vollständiger Erfüllung, hier am Mittwoch, 3. März 2027 (Kalendermonat, § 902 Abs 2 ABGB;
  `ruecktritt_kredit_ausgeblieben`).
* **Die Klauseln:** Verzugszinsen über fünf Prozentpunkte über dem Vertragszins und der Haftungsausschluss für
  grobe Fahrlässigkeit sind für den Verbraucher jedenfalls nicht verbindlich (§ 6 Abs 1 Z 13 und Z 9); die
  Schiedsklausel nur, weil nicht ausgehandelt (§ 6 Abs 2 Z 7); der Gewährleistungsausschluss vor Kenntnis des
  Mangels ist unwirksam (§ 9 KSchG) (`klauseln_nicht_verbindlich`, `gewaehrleistung_nicht_ausschliessbar`).
* **Der Gerichtsstand Wien** hilft dem Studio nichts, denn Anna hat Wohnsitz in Graz; nach der Jurisdiktionsnorm
  allein wäre Wien möglich (§ 14 Abs 1 KSchG, §§ 88, 104 JN; `gerichtsstand_nur_graz`).
* **Kleinigkeiten, die Geld kosten:** Ohne vorherigen Hinweis schuldet Anna für den Kostenvoranschlag nichts
  (§ 5 Abs 1; `kostenvoranschlag_gratis`). Das Abo kann sie zum Ablauf des ersten Jahres, danach halbjährlich,
  mit zwei Monaten Frist kündigen; ihre Kündigung im Monat 14 wirkt zum Monat 18 (§ 15 Abs 1 und 4;
  `abo_kuendigung`).

## Verwendete Normen

RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
KSchG § 1 (`NOR12041200`), § 3 (`NOR40204682`), § 3a (`NOR40204683`), § 5 (`NOR12031487`), § 6
(`NOR40274264`), § 9 (`NOR40237225`), § 14 (`NOR12039869`), § 15 (`NOR12031497`); JN §§ 88 (`NOR40070368`),
104 (`NOR12039784`) in `JN/Zustaendigkeit.lean`.

## Nicht modelliert

* Ob der Kaufvertrag dem FAGG unterliegt (dann wäre § 3 KSchG ausgeschlossen, § 3 Abs 3 Z 4 KSchG; im Fall
  wird es als Annahme verneint). Das ist keineswegs sicher: § 3 Z 1 lit d FAGG erfasst Verträge, die „auf einem
  Ausflug geschlossen“ werden, den der Unternehmer in der Absicht oder mit dem Ergebnis organisiert hat, dass er
  wirbt und verkauft, und lit c Verträge unmittelbar nach persönlicher Ansprache außerhalb der Geschäftsräume.
  Ob eine Werbefahrt in das Studio darunter fällt, ist offen; dann gälte das Rücktrittsrecht nach dem FAGG
  statt des § 3 KSchG. Die Rechtsfolgen eines Rücktritts
  (Rückabwicklung, Entgelt für die Benützung, § 4 KSchG).
* Die Kreditzusage als „maßgeblicher Umstand“ und ihre Darstellung als wahrscheinlich durch den Verkäufer (im Fall
  vorausgesetzt), und ob eine Fahrt als „Werbefahrt“ gilt.
* Alle Ziffern des § 6 außer den hier genannten; das Verfahren, in dem Unverbindlichkeit geltend gemacht wird;
  Verbandsklagen (§ 28 KSchG).
* Kalendertage beim Rücktritt nach § 3: Tage sind Zahlen (Tag 0 = Vertragsabschluss), ein Jahr hat 365 Tage, freie
  Tage rücken nicht; die Zahlen sind das rechnerische Ende (im Kalender wäre die Frist bei einem dazwischenliegenden
  29. Februar einen Tag länger, siehe `KSchG/Ruecktritt.lean`, `fristendeAbDatum`). Der Rücktritt nach § 3a rechnet mit
  Datum (`KSchG/RuecktrittFristende.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 4.6: Die Küche von der Werbefahrt (§§ 1, 3, 3a, 5, 6, 9, 14, 15 KSchG) | `ruecktritt_werbefahrt`, `ruecktritt_kredit_ausgeblieben`, `gerichtsstand_nur_graz`

namespace AustrianLawLean.Faelle.Kuechenkauf

open KSchG

/-- Anna Huber: Verbraucherin. -/
def anna : Geltungsbereich.Partei := {}

/-- Das Küchenstudio: Unternehmer. -/
def studio : Geltungsbereich.Partei :=
  { dauerhafteOrganisation := true, geschaeftGehoertZumBetrieb := true }

/-- Der Küchenkauf: Werbefahrt, 12 000 Euro, Abschluss am Tag 0 in den Geschäftsräumen. -/
def kauf : Ruecktritt.Geschaeft :=
  { verbrauchergeschaeft := Geltungsbereich.verbrauchergeschaeft studio anna false,
    ort := .werbefahrt, entgeltCent := 1200000 }

/-- Teil 1: Das Studio ist Unternehmer, Anna Verbraucherin; es liegt ein Verbrauchergeschäft vor. -/
theorem anna_und_studio :
    Geltungsbereich.istUnternehmer studio = true ∧ Geltungsbereich.istVerbraucher anna = true ∧
    Geltungsbereich.verbrauchergeschaeft studio anna false = true := by
  decide

/-- Teil 2: Rücktritt nach § 3 Abs 2 KSchG: Ohne Urkunde läuft die Frist ab dem Tag der Lieferung der Ware
    (Tag 60, spätere von Vertragsabschluss und Besitzerlangung) 379 Tage lang: ein Rücktritt am Tag 200 und
    noch am Tag 439 ist rechtzeitig, am Tag 440 nicht mehr. -/
theorem ruecktritt_werbefahrt :
    Ruecktritt.hatRuecktrittsrecht kauf = true ∧
    Ruecktritt.rechtzeitig { vertragstag := 0, lieferTag := some 60 } 200 = true ∧
    Ruecktritt.rechtzeitig { vertragstag := 0, lieferTag := some 60 } 439 = true ∧
    Ruecktritt.rechtzeitig { vertragstag := 0, lieferTag := some 60 } 440 = false := by
  decide

/-- Teil 2b: Hätte das Studio die Urkunde am Tag 100 nachgeholt, wäre die Frist am Tag 114 abgelaufen; am Tag 200
    ginge der Rücktritt nicht mehr. -/
theorem nachholung_der_urkunde :
    Ruecktritt.fristende { vertragstag := 0, lieferTag := some 60, urkundeTag := some 100 } = 114 ∧
    Ruecktritt.rechtzeitig { vertragstag := 0, lieferTag := some 60, urkundeTag := some 100 } 200 = false := by
  decide

/-- Teil 3: Rücktritt nach § 3a: Der Kredit ist ausgeblieben. Ohne Belehrung kann Anna bis einen Monat nach vollständiger
    Erfüllung zurücktreten: Geliefert und bezahlt wird am 3. Februar 2027, der Rücktritt ist bis Mittwoch, 3. März 2027
    rechtzeitig, am 4. März nicht mehr. -/
theorem ruecktritt_kredit_ausgeblieben :
    Ruecktritt.hatRecht3a
      { verbrauchergeschaeft := true, umstand := .kredit, alsWahrscheinlichDargestellt := true,
        ausgeblieben := true } = true ∧
    RuecktrittFristende.rechtzeitig3a ⟨2026, 12, 5⟩ ⟨2026, 12, 15⟩ none (some ⟨2027, 2, 3⟩) ⟨2026, 12, 25⟩ = some .ja ∧
    RuecktrittFristende.rechtzeitig3a ⟨2026, 12, 5⟩ ⟨2026, 12, 15⟩ none (some ⟨2027, 2, 3⟩) ⟨2027, 3, 3⟩ = some .ja ∧
    RuecktrittFristende.rechtzeitig3a ⟨2026, 12, 5⟩ ⟨2026, 12, 15⟩ none (some ⟨2027, 2, 3⟩) ⟨2027, 3, 4⟩ = some .nein := by
  decide +kernel

/-- Teil 4: Die Klauseln: Verzugszinsen 14 statt höchstens 13 Prozent, Haftungsausschluss auch bei grober
    Fahrlässigkeit für sonstige Schäden, beides nach Abs 1 nicht verbindlich; die Schiedsklausel nach Abs 2, weil
    nicht ausgehandelt; wird sie ausgehandelt, greift § 6 nicht (bleibt offen, ob sonst etwas dagegen spricht). -/
theorem klauseln_nicht_verbindlich :
    let r : Klauseln.Rahmen := { Klauseln.rahmenAusParteien studio anna false with agbOderFormblatt := true }
    Klauseln.befund (.verzugszinsen 800 1400) r = .unverbindlichAbs1 ∧
    Klauseln.befund (.haftungsausschluss .sonstigerSchaden .grobOderVorsatz) r = .unverbindlichAbs1 ∧
    Klauseln.befund .schiedsklausel r = .unverbindlichAbs2 ∧
    Klauseln.befund .schiedsklausel { r with ausgehandelt := true } = .keinTatbestandKSchG6 := by
  decide

/-- Teil 4b: Der Gewährleistungsausschluss vor Kenntnis des Mangels ist im Verbrauchergeschäft unwirksam
    (§ 9 KSchG). -/
theorem gewaehrleistung_nicht_ausschliessbar :
    Geltungsbereich.ausschlussUnwirksam (Geltungsbereich.verbrauchergeschaeft studio anna false) true = true := by
  decide

/-- Teil 5: Das Studio sitzt im Sprengel 1010 (Wien), Anna wohnt im Sprengel 8010 (Graz). Nach der
    Jurisdiktionsnorm allein käme Wien in Frage, nach § 14 Abs 1 KSchG nur Graz. -/
theorem gerichtsstand_nur_graz :
    let l : JN.Zustaendigkeit.Gerichtsstandslage :=
      { wohnsitze := [8010], erfuellungsort := some 1010, erfuellungsortUrkundlich := true,
        vereinbart := some 1010, vereinbartUrkundlich := true, vereinbartBestimmt := true }
    1010 ∈ JN.Zustaendigkeit.moeglicheGerichte l false true true ∧
    Gerichtsstand.moeglicheGerichteGegenVerbraucher l {} false true true = [8010] := by
  decide

/-- Teil 6: Kostenvoranschlag: ohne vorherigen Hinweis 0 Euro; mit Hinweis (und wirksamer Entgeltvereinbarung,
    denn nach § 1170a ABGB ist ein Kostenvoranschlag im Zweifel unentgeltlich) höchstens die vereinbarten
    150 Euro. -/
theorem kostenvoranschlag_gratis :
    Geltungsbereich.kostenvoranschlagEntgelt false 15000 = 0 ∧
    Geltungsbereich.kostenvoranschlagEntgelt true 15000 = 15000 := by
  decide

/-- Teil 7: Das Kochboxen-Abo fällt unter § 15; Annas Kündigung im Monat 14 wirkt (Frist zwei Monate, also
    bis Monat 16, nächster Termin) zum Monat 18, eine Kündigung im Monat 17 erst zum Monat 24. -/
theorem abo_kuendigung :
    Wiederkehrend.anwendbar
      { verbrauchergeschaeft := true, lieferungOderWerkleistung := true, wiederholteGeldzahlungen := true,
        dauerMonate := none } = true ∧
    Wiederkehrend.wirksamZum Wiederkehrend.regelAbs1 14 = 18 ∧
    Wiederkehrend.wirksamZum Wiederkehrend.regelAbs1 17 = 24 := by
  decide

end AustrianLawLean.Faelle.Kuechenkauf
