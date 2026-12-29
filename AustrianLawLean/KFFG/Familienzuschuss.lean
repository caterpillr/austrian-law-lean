import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Familienförderungsgesetz – K-FFG (Familienzuschuss, §§ 3, 5, 6, 8, 9a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 10000132, abgerufen am 28. Dezember 2026.
Die Bestimmungen sind in den Fassungen vom 1. März 2022 (§ 2, § 5), 1. Jänner 2025 (§ 3, § 6, § 8,
§ 9, § 9a, § 13a, § 18) und 1. September 2025 (§ 11, Anlage 1) in Kraft getreten; die Dokumentnummern
(LKT…): § 2 LKT40016566, § 3 LKT40019942, § 5 LKT40016568, § 6 LKT40019943, § 8 LKT40019945,
§ 9 LKT40019946, § 9a LKT40019947. Der Familienzuschuss ist Gegenstand dieses Moduls; Familienkarte (§ 13a),
Familienförderungsbeirat (§§ 10 bis 12), Datenschutz (§ 15) und Abgabenfreiheit (§ 16) sind nicht
modelliert.

§ 6 Abs 1 K-FFG (Wortlaut, Auszug): „Das Ergebnis ist auf volle Eurobeträge auf- oder abzurunden.“

§ 6 Abs 2 K-FFG (Wortlaut): „a) 1,0 Gewichtungseinheiten für einen unterhaltspflichtigen Erwachsenen;
b) 0,8 Gewichtungseinheiten für einen zweiten Erwachsenen; c) 0,5 Gewichtungseinheiten für jedes
unterhaltsberechtigte Kind mit Anspruch auf Familienbeihilfe; d) 1,6 Gewichtungseinheiten für
Alleinerzieher.“

§ 5 Abs 1 lit a K-FFG (Wortlaut, Auszug): „… und das zehnte Lebensjahr noch nicht vollendet hat …“

§ 8 Abs 6 K-FFG (Wortlaut): „In jenem Monat, in dem das im gemeinsamen Haushalt lebende Kind das
zehnte Lebensjahr vollendet, darf der Familienzuschuss letztmalig gewährt werden.“

§ 3 Abs 4 K-FFG (Wortlaut): „Der Familienzuschuss ist jeweils für höchstens sechs Monate zu gewähren.
[…] Der Gesamtzeitraum des Förderbezuges darf 48 Monate nicht übersteigen.“

§ 9a Abs 1 K-FFG (Wortlaut): „Die Einstellung erfolgt jeweils mit dem dem Entfall folgenden
Monatsersten.“

§ 9a Abs 4 K-FFG (Wortlaut, Auszug): „Das Recht zur Einforderung der Rückerstattung … verjährt drei
Jahre nach Ablauf jenes Jahres, in dem die Familienförderung zuletzt ausgezahlt wurde.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Das Modell gibt die Fassungen wieder, die das RIS am 28. Dezember 2026 ausweist: § 5 Abs 1 ab 1. März 2022,
§ 3, § 6, § 8, § 9 und § 9a ab 1. Jänner 2025. Die Beträge des § 6 Abs 3 gelten in dieser Fassung; für einen Monat
vor dem 1. Jänner 2025 ist das Modell nicht geprüft. Seit dem 1. Jänner 2026 gilt die Kärntner Familienzuschussverordnung
2026 (Gesetzesnummer 20001016, LGBl. Nr. 95/2025, kundgemacht am 23. Dezember 2025) nach § 6 Abs 4; ihre Beträge sind aus
dem authentischen Landesgesetzblatt gelesen. § 1: ‚bis zu einschließlich 367 Euro 279 Euro; von 368 bis zu 478 Euro 254 Euro; von 479
bis zu 596 Euro 224 Euro; von 597 bis zu 712 Euro 195 Euro; von 713 bis zu 824 Euro 165 Euro; von 825 bis zu 938 Euro 136 Euro; von 939
bis zu 1.084 Euro 112 Euro; von 1.085 bis zu 1.188 Euro 62 Euro.‘ § 2: ‚Diese Verordnung tritt mit 1. Jänner 2026 in Kraft.‘

**Aufhebung mit 1. Jänner 2027.** Landesgesetzblatt für Kärnten, LGBl. Nr. 95/2026 (ausgegeben am 22. Dezember 2026), Art. I Z 2: ‚Der 1., 2. und 3.
Abschnitt mit den §§ 1 bis 12 entfallen.‘ Art. III Abs 1: ‚Dieses Gesetz tritt an dem der Kundmachung folgenden Monatsersten in Kraft.‘
Art. III Abs 2: ‚Ein im Zeitpunkt des Inkrafttretens dieses Gesetzes laufend zuerkannter Familienzuschuss ist bis zum Ablauf des
gewährten Zeitraumes weiter auszuzahlen.‘ Für diese und für früher gewährte Zuschüsse gelten die alten Bestimmungen weiter, auch
Meldung, Einstellung und Rückerstattung. Neue Zuschüsse gibt es daher nicht mehr (`zahlbarAb2027`); `monatsbetragAm` gibt ab 2027
`none`, ein laufender Zuschuss bleibt beim zuerkannten Betrag. Gelesen am 30. Dezember 2026 im Landesgesetzblatt; die
konsolidierte Fassung im RIS zeigte noch den alten Text. Die Familienkarte (§ 13a) entfällt nicht.
Das Alter des Kindes (§ 5 Abs 1 lit a) wird je Monat geprüft.

## Rechtsprechung

Abgefragt am 28. Dezember 2026: Landesverwaltungsgericht Kärnten, Suchworte ‚Familienzuschuss UND Kärnten‘ (7 Treffer,
keiner mit einer Norm des K-FFG), ‚Familienförderungsgesetz UND Kärnten‘ (0); Verwaltungsgerichtshof ‚Familienzuschuss
UND Kärnten‘ (0). Keine Entscheidung zu § 6, § 8 Abs 6 oder § 9a. Zur Verordnung nach § 6 Abs 4 (abgefragt am 29. Dezember 2026, Verwaltungsgerichtshof, Landesverwaltungsgericht,
Verfassungsgerichtshof unter ihrem Titel) kein Rechtssatz.

## Befunde

* **Die Stufen sind lückenlos.** Jedes gewichtete Pro-Kopf-Einkommen bis 1 143 Euro (2025) und bis 1 188 Euro (2026) hat
  genau einen Monatsbetrag (`betrag_lueckenlos`, `betrag2026_lueckenlos`). Die Grenze „bis zu 1.143,50 Euro“ (2025) wird genau in
  Cent geprüft: ein Pro-Kopf-Einkommen von genau 1 143,50 Euro zählt, obwohl es auf 1 144 gerundet würde (`grenze_genau`).
* **Ein Alleinerzieher hat das höhere Gewicht nicht zusätzlich.** Nach § 6 Abs 2 lit d ersetzt
  das Gewicht 1,6 die Gewichte für den Erwachsenen. Die wörtliche Summe 1,0 + 1,6 (+ 0,5 je Kind) würde das
  Gewicht erhöhen und den Pro-Kopf-Betrag senken, der Zuschuss stiege dann eher (`alleinerzieher_nicht_summe`: 210
  statt 310 bei einem Kind). Das ist eine Lesart.
* **Der Zuschuss endet mit dem Monat, in dem das Kind das zehnte Lebensjahr vollendet.** Nach § 8 Abs 6 darf er
  in diesem Monat letztmalig gewährt werden. Ein Monat ist zahlbar, wenn das Kind zu Monatsbeginn höchstens 119
  Monate alt ist, und im Monat der Vollendung auch dann, wenn es schon 120 Monate hat (ein Kind, das am Ersten
  des Monats Geburtstag hat; Eingabe `vollendetInMonat`; `monat_zahlbar_grenze`).
* **Die Gesamtdauer ist 48 Monate, die Antragsdauer sechs Monate.** Beide Grenzen gelten getrennt
  (`dauer_grenzen`).
* **Beträge je Jahr.** 2025 gelten die Beträge des Gesetzestextes, 2026 die der Verordnung (LGBl. Nr. 95/2025).

## Spannungen

Keine.

## Nicht modelliert

* **Einkommensbegriff** (§ 7 Abs 3 und 4: Bruttobezüge, Werbungskosten, Abfertigungen, Familienbonus,
  Lohnsteuer, Sonderausgaben): das anrechenbare Jahreseinkommen wird als Eingabe übergeben.
* **Verweis § 5 Abs 1 lit c auf § 7 Abs 2:** § 7 Abs 2 ist entfallen; das gewichtete Pro-Kopf-Einkommen
  ist in § 6 Abs 1 und 2 bestimmt. Das Modell folgt § 6.
* **Pflege und Erziehung im gemeinsamen Haushalt** (§ 4 erster Satz): die Voraussetzung wird durch die Eingaben
  `foerderungswerber` (§ 2) und `ueberwiegendBetreut` (§ 5 Abs 1 lit g) abgebildet, nicht als eigene Prüfung.
* **Förderungsgrundsätze** (§ 3): Abs 1 ist ein Ziel ohne Rechtsfolge; Abs 2 gewährt den Zuschuss nur auf Antrag
  (eine Eingabe, nicht als Voraussetzung im Modell); Abs 3 (keine Pfändung) ist nicht modelliert.
* **Meldung von Änderungen** (§ 9: spätestens vier Wochen nach Kenntnis; nur die Voraussetzungen des § 5 Abs 1
  lit a, b, d, f und g) und **Antrag** (§ 8: Nachforderung von Unterlagen mit einer Frist von mindestens zwei
  Wochen): Eingaben, nicht als Fristen gerechnet. Von § 9 ist nur die Höchstfrist von vier Wochen gerechnet.
* **Familienkarte** (§ 13a), **Familienförderungsbeirat** (§§ 10 bis 12), **Förderung ohne Zuschuss**
  (§ 13), **Datenschutz** (§ 15) und **Abgabenfreiheit** (§ 16).
* **Rückerstattung** (§ 9a Abs 2 und 3: Teilbeträge, Stundung, Nachsicht) und die **Unterbrechung der
  Verjährung** (§ 9a Abs 4 letzter Satz): der Verjährungssatz gilt ohne Unterbrechung.
* **Übergangsbestimmungen** (Anlage 1, Art II des Gesetzes LGBl. Nr. 67/2010: Neubemessung laufender
  Leistungen): nicht modelliert; das Modell gilt nur für Zuschüsse nach der Fassung von 2025.
* **Förderungswerber mit Kind im Haushalt** (§ 2 Abs 1) ist eine eigene Eingabe in `Tatsachen`; ein Wahl-, Stief-
  oder Pflegekind (§ 2 Abs 2) muss der Anwender selbst als Kind im Haushalt angeben.
* **Härtefall** (§ 5 Abs 2: Kind nicht im Haushalt, Bezug zwischen Elternteil und Kind): nicht modelliert.
* **Einkommensgrenze in § 5 Abs 1 lit c** wird über die Stufen von § 6 Abs 3 bzw. der Verordnung geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.KFFG.Familienzuschuss

/-- § 6 Abs 2: Haushaltsform. `alleinerziehend` ist lit d (1,6), `zweiErwachsene` sind lit a und b
(1,0 und 0,8). Lesart: lit d ersetzt lit a, es addiert sich nicht. -/
inductive Haushalt where
  | alleinerziehend
  | zweiErwachsene
  deriving DecidableEq

/-- § 6 Abs 2: Gewichtung in Hundertsteln (1,0 = 100, 0,8 = 80, 0,5 = 50, 1,6 = 160). -/
def gewichtung (h : Haushalt) (kinder : Nat) : Nat :=
  (match h with
   | .alleinerziehend => 160
   | .zweiErwachsene => 100 + 80) + 50 * kinder

/-- § 6 Abs 1: gewichtetes Pro-Kopf-Einkommen in ganzen Euro. `jahrCent` ist das Jahreseinkommen in Cent,
`w` die Gewichtung in Hundertsteln. Monatlich in Euro ist `jahrCent / (12 · w)`; die Rundung auf volle
Euro ist kaufmännisch (halbe Euro aufrunden), eine Lesart: der Gesetzestext sagt nur „auf- oder abzurunden“. -/
def proKopfEuro (jahrCent w : Nat) : Nat := (2 * jahrCent + 12 * w) / (24 * w)

/-- § 6 Abs 3: Stufen (Obergrenze einschließlich, Monatsbetrag in Euro). Der Gesetzestext nennt die
Obergrenze 1 143,50 Euro; bei ganzen Euro gilt 1 143 als letzte Stufe. -/
def stufen : List (Nat × Nat) :=
  [(353, 269), (460, 244), (574, 216), (685, 188), (793, 159), (903, 131), (1043, 108), (1143, 60)]

/-- § 6 Abs 3: Monatsbetrag zu einem gewichteten Pro-Kopf-Einkommen in ganzen Euro.
`none`: über der Obergrenze, dann fehlt die Voraussetzung des § 5 Abs 1 lit c. -/
def betragZu (p : Nat) : Option Nat :=
  (stufen.find? (fun s => decide (p ≤ s.1))).map (fun s => s.2)

/-- § 6 Abs 3 (2025): Monatsbetrag aus Jahreseinkommen (Cent) und Gewichtung. Die Obergrenze „1.143,50 Euro“ wird in Cent
geprüft: Genau 1 143,50 Euro (auf 1 144 gerundet) liegt noch in der letzten Stufe. -/
def betrag2025 (jahrCent w : Nat) : Option Nat :=
  let p := proKopfEuro jahrCent w
  if p = 1144 ∧ 2 * jahrCent ≤ 27444 * w then some 60 else betragZu p

/-- Verordnung LGBl. Nr. 95/2025, § 1 (ab 1. Jänner 2026): Stufen (Obergrenze einschließlich, Monatsbetrag in Euro). -/
def stufen2026 : List (Nat × Nat) :=
  [(367, 279), (478, 254), (596, 224), (712, 195), (824, 165), (938, 136), (1084, 112), (1188, 62)]

/-- Monatsbetrag 2026 zum gewichteten Pro-Kopf-Einkommen in ganzen Euro (§ 6 Abs 1: gerundet). -/
def betragZu2026 (p : Nat) : Option Nat :=
  (stufen2026.find? (fun s => decide (p ≤ s.1))).map (fun s => s.2)

/-- Die Tatsachen des § 5 Abs 1 (Pflichtangaben, keine Voreinstellung). Lit c wird über das
Pro-Kopf-Einkommen geprüft, nicht hier. -/
structure Tatsachen where
  /-- § 5 Abs 1 lit a: österreichische Staatsbürgerschaft (oder gleichgestellt) des Kindes. -/
  staatsbuergerschaft : Bool
  /-- § 5 Abs 1 lit b: Hauptwohnsitz von Förderungswerbern und Kind in Kärnten. -/
  hauptwohnsitzKaernten : Bool
  /-- § 5 Abs 1 lit d: Anspruch auf Familienbeihilfe für das Kind. -/
  familienbeihilfe : Bool
  /-- § 5 Abs 1 lit e: richtige und vollständige Angaben versichert. -/
  angabenRichtig : Bool
  /-- § 5 Abs 1 lit f: kein Anspruch auf Kinderbetreuungsgeld für das Kind. -/
  keinKinderbetreuungsgeld : Bool
  /-- § 5 Abs 1 lit g: überwiegende Betreuung durch die Förderungswerber. -/
  ueberwiegendBetreut : Bool
  /-- § 2 Abs 1: Förderungswerber (Alleinerziehende oder Paare), die mindestens ein im gemeinsamen
  Haushalt lebendes eigenes Kind versorgen. Ein Kind im Sinne des § 2 Abs 2 (Wahl-, Stief-, Pflegekind)
  ist eine Eingabe. -/
  foerderungswerber : Bool

/-- § 5 Abs 1 lit a und § 8 Abs 6 (Teil): das Kind hat das zehnte Lebensjahr noch nicht vollendet, oder es
vollendet es in diesem Monat (dann ist dieser Monat der letzte, § 8 Abs 6). `vollendeteMonate`: vollendete
Monate zu Monatsbeginn (Lesart: Kalendermonate, Vollendung = 120 Monate); `vollendetInMonat`: die Vollendung
des zehnten Lebensjahres fällt in diesen Monat. -/
def alterZahlbar (vollendeteMonate : Nat) (vollendetInMonat : Bool) : Bool :=
  decide (vollendeteMonate ≤ 119) || (decide (vollendeteMonate = 120) && vollendetInMonat)

/-- § 5 Abs 1: alle Voraussetzungen außer dem Alter stehen fest (lit a bis g), und das
gewichtete Pro-Kopf-Einkommen liegt innerhalb der Grenzbeträge (lit c). -/
def voraussetzungenFestgestellt (t : Tatsachen) (betrag : Option Nat) : Bool :=
  t.foerderungswerber && t.staatsbuergerschaft && t.hauptwohnsitzKaernten && t.familienbeihilfe
    && t.angabenRichtig && t.keinKinderbetreuungsgeld && t.ueberwiegendBetreut && betrag.isSome

/-- § 6 Abs 1 bis 3 mit § 5 Abs 1: Monatsbetrag des Familienzuschusses für einen Monat, in dem
das Kind noch zahlbar ist (siehe `alterZahlbar`). `none`: keine Förderung, auch ohne Kind im Haushalt
(§ 2 Abs 1: Förderungswerber mit mindestens einem Kind). Die Beträge sind die des Gesetzestextes (2025).
`none` heißt: kein Anspruch nach der Regel des § 5 Abs 1; der Zuschuss in Härtefällen (§ 5 Abs 2) ist nicht modelliert. -/
def monatsbetrag (h : Haushalt) (kinder jahrCent : Nat) (t : Tatsachen) : Option Nat :=
  let b := betrag2025 jahrCent (gewichtung h kinder)
  if kinder = 0 then none
  else if voraussetzungenFestgestellt t b then b else none

/-- Wie `monatsbetrag`, mit den Beträgen der Verordnung für 2026. -/
def monatsbetrag2026 (h : Haushalt) (kinder jahrCent : Nat) (t : Tatsachen) : Option Nat :=
  let b := betragZu2026 (proKopfEuro jahrCent (gewichtung h kinder))
  if kinder = 0 then none
  else if voraussetzungenFestgestellt t b then b else none

/-- § 3 Abs 4: ein Antrag gilt für höchstens sechs Monate. -/
def antragsdauerZulaessig (monate : Nat) : Bool := decide (monate ≤ 6)

/-- § 3 Abs 4: die Gesamtdauer des Förderbezugs darf 48 Monate nicht übersteigen. -/
def gesamtdauerZulaessig (bisher neu : Nat) : Bool := decide (bisher + neu ≤ 48)

/-- § 8 Abs 6: der Zuschuss wird ab dem der Antragstellung folgenden Monatsersten gewährt.
Monate sind als fortlaufende Nummern gezählt; der Antrag im Monat `m` wirkt ab `m + 1`. -/
def beginnMonat (antragMonat : Nat) : Nat := antragMonat + 1

/-- § 9a Abs 1: Entfällt eine Voraussetzung im Monat `m` an einem Tag nach dem Ersten, wird mit dem
folgenden Monatsersten eingestellt; der Monat `m` wird noch gezahlt (letzter Zahlungsmonat `m`).
Lesart für den Ersten des Monats: der „folgende Monatserste“ ist der des nächsten Monats, `m` wird
noch gezahlt. Die Gegenlesart (der Entfall am Ersten zählt schon zur Einstellung) gibt `m - 1`. -/
def letzterZahlungsmonat (entfallMonat : Nat) (amErstenTag gegenlesart : Bool) : Nat :=
  if amErstenTag && gegenlesart then entfallMonat - 1 else entfallMonat

/-- § 9 Satz 1: Eine nachträgliche Änderung oder der Wegfall einer Voraussetzung nach § 5 Abs 1 lit a, b, d, f oder g ist
„unverzüglich, spätestens jedoch nach vier Wochen ab der Kenntnis“ mitzuteilen. Gerechnet wird nur die Höchstfrist von 28 Tagen:
`ja` heißt, sie ist eingehalten; ob unverzüglich gemeldet wurde, sagt das Ergebnis nicht. Fällt der 28. Tag auf einen Samstag,
Sonntag oder Feiertag, ist die Zeit bis zum nächsten Werktag `offen`. `none` vor dem 1. Jänner 2025 (ältere Fassung nicht modelliert). -/
def meldungHoechstfristGewahrt (kenntnis meldung : Grundlagen.Datum) : Option Grundlagen.Wertung.Wertung :=
  if Grundlagen.Datum.lt kenntnis ⟨2025, 1, 1⟩ then none
  else some (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung (Grundlagen.Datum.plusTage kenntnis 28) meldung)

/-- Kenntnis am Montag, 11. Jänner 2027: Der 8. Februar ist rechtzeitig, der 9. nicht. -/
theorem meldung_hoechstfrist_grenze :
    meldungHoechstfristGewahrt ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = some .ja ∧
    meldungHoechstfristGewahrt ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein := by decide +kernel

/-- Kenntnis am 31. Dezember 2024: keine Aussage; ab dem 1. Jänner 2025 wird gerechnet. -/
theorem meldung_hoechstfrist_stand :
    meldungHoechstfristGewahrt ⟨2024, 12, 31⟩ ⟨2025, 1, 2⟩ = none ∧
    meldungHoechstfristGewahrt ⟨2025, 1, 1⟩ ⟨2025, 1, 2⟩ = some .ja := by decide +kernel

/-- § 9a Abs 4: die Rückforderung verjährt drei Jahre nach Ablauf des Jahres der letzten Auszahlung,
also ab dem 1. Jänner des vierten Jahres danach (ohne Unterbrechung). Beide Lesarten (‚nach Ablauf
des Jahres‘ oder ‚ab dem 1. Jänner des folgenden Jahres‘) ergeben dasselbe Ende. Offen und nicht gerechnet:
ob das Ende nach § 903 ABGB auf den nächsten Werktag rückt, wenn der 31. Dezember auf einen Sonntag fällt
(der 1. Jänner ist Feiertag); das Modell verschiebt nicht. -/
def rueckforderungVerjaehrt (letzteAuszahlungsjahr jetzt : Nat) : Bool :=
  decide (letzteAuszahlungsjahr + 4 ≤ jetzt)

/-- Datum als Zahl Jahr·10000 + Monat·100 + Tag, für den Vergleich mit dem Inkrafttreten. -/
def datumKey (jahr monat tag : Nat) : Nat := jahr * 10000 + monat * 100 + tag

/-- Stichtag (Schlüssel aus `datumKey`): 2025 die Beträge des § 6 Abs 3, 2026 die der Verordnung; vor dem 1. Jänner 2025
(ältere Fassung) keine Aussage und ab dem 1. Jänner 2027 (aufgehoben, siehe `zahlbarAb2027`) kein neuer Betrag, `none`. -/
def monatsbetragAm (stichtag : Nat) (h : Haushalt) (kinder jahrCent : Nat) (t : Tatsachen) : Option Nat :=
  if stichtag < datumKey 2025 1 1 ∨ datumKey 2027 1 1 ≤ stichtag then none
  else if datumKey 2026 1 1 ≤ stichtag then monatsbetrag2026 h kinder jahrCent t
  else monatsbetrag h kinder jahrCent t

/-- Die Grenzen der Stichtage: 1. Jänner 2025 bis 31. Dezember 2026. -/
example (h : Haushalt) (k j : Nat) (t : Tatsachen) :
    monatsbetragAm (datumKey 2024 12 31) h k j t = none ∧ monatsbetragAm (datumKey 2027 1 1) h k j t = none ∧
    monatsbetragAm (datumKey 2025 1 1) h k j t = monatsbetrag h k j t ∧
    monatsbetragAm (datumKey 2025 12 31) h k j t = monatsbetrag h k j t ∧
    monatsbetragAm (datumKey 2026 1 1) h k j t = monatsbetrag2026 h k j t := by
  simp [monatsbetragAm, datumKey]

/-- LGBl. Nr. 95/2026 Art. III Abs 1: Mit diesem Tag entfallen die §§ 1 bis 12. -/
def aufhebung : Grundlagen.Datum := ⟨2027, 1, 1⟩

/-- LGBl. Nr. 95/2026 Art. I Z 2 und Art. III Abs 2: Ist an einem Tag ab 2027 noch Familienzuschuss auszuzahlen?
`zuerkannt`: Tag der Zuerkennung und letzter Tag des gewährten Zeitraums, `none` ohne Zuerkennung; `antrag`: Tag des Antrags.
Ein vor 2027 zuerkannter Zuschuss läuft bis zum Ende des gewährten Zeitraums (`ja`; die Einstellung nach § 9a bleibt möglich),
danach und für neue Anträge `nein`. Für einen Antrag von 2026, über den erst 2027 entschieden wird, fehlt eine Übergangsregel:
`offen`. Vor 2027 gilt das alte Recht, dazu sagt diese Funktion nichts: `offen`. -/
def zahlbarAb2027 (antrag : Grundlagen.Datum) (zuerkannt : Option (Grundlagen.Datum × Grundlagen.Datum))
    (tag : Grundlagen.Datum) : Grundlagen.Wertung.Wertung :=
  if Grundlagen.Datum.lt tag aufhebung then .offen
  else if !Grundlagen.Datum.lt antrag aufhebung then .nein
  else match zuerkannt with
    | none => .offen
    | some (am, bis) =>
      if !Grundlagen.Datum.lt am aufhebung then .offen
      else if Grundlagen.Datum.le tag bis then .ja else .nein

/-- **Ab 2027 gibt es keinen neuen Kärntner Familienzuschuss; ein laufender wird bis zum Ende des gewährten Zeitraums gezahlt.** -/
theorem kffg_auslauf_2027 :
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 10, 20⟩, ⟨2027, 4, 30⟩)) ⟨2027, 1, 1⟩ = .ja ∧
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 10, 20⟩, ⟨2027, 4, 30⟩)) ⟨2027, 4, 30⟩ = .ja ∧
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 10, 20⟩, ⟨2027, 4, 30⟩)) ⟨2027, 5, 1⟩ = .nein ∧
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 12, 31⟩, ⟨2027, 4, 30⟩)) ⟨2027, 2, 1⟩ = .ja ∧
    zahlbarAb2027 ⟨2026, 12, 31⟩ (some (⟨2027, 1, 1⟩, ⟨2027, 6, 30⟩)) ⟨2027, 2, 1⟩ = .offen ∧
    zahlbarAb2027 ⟨2026, 12, 31⟩ none ⟨2027, 2, 1⟩ = .offen ∧
    zahlbarAb2027 ⟨2027, 1, 1⟩ none ⟨2027, 2, 1⟩ = .nein ∧
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 10, 20⟩, ⟨2027, 4, 30⟩)) ⟨2026, 12, 31⟩ = .offen := by decide +kernel

/-! ## Sätze und Beispiele -/

/-- Beispiel: Zwei Erwachsene mit zwei Kindern haben 2,80 (280 Hundertstel). -/
example : gewichtung .zweiErwachsene 2 = 280 := by decide

/-- Alleinerzieher mit einem Kind: 1,6 + 0,5 = 2,1, nicht 2,6 (Lesart zu § 6 Abs 2 lit d). -/
theorem alleinerzieher_nicht_summe : gewichtung .alleinerziehend 1 = 210 := by decide

/-- Gegenbeispiel zur wörtlichen Summe: 1,0 + 1,6 + 0,5 = 3,1 wäre 310, das Modell nimmt 210. -/
example : gewichtung .alleinerziehend 1 ≠ 310 := by decide

/-- § 6 Abs 1: 1 200 Euro Jahreseinkommen, zwei Erwachsene ohne Kinder: 55,56 Euro monatlich pro Kopf,
gerundet 56. -/
example : proKopfEuro 120000 180 = 56 := by decide

/-- Ohne Kind kein Zuschuss (§ 2 Abs 1), auch wenn die übrigen Eingaben stimmen. -/
example : monatsbetrag .zweiErwachsene 0 3600000 ⟨true, true, true, true, true, true, true⟩ = none := by decide

/-- Rundung: 187,50 Euro monatlich (3 600 Euro im Jahr, Alleinerzieher ohne Kind) wird 188. -/
theorem rundung_halbe_euro_aufrunden : proKopfEuro 360000 160 = 188 := by decide

/-- § 6 Abs 3, Grenzen: 353 Euro ist noch 269 Euro, 354 Euro schon 244 Euro. -/
theorem betrag_grenze_unten : betragZu 353 = some 269 ∧ betragZu 354 = some 244 := by decide

/-- § 6 Abs 3, Grenzen oben: 1 143 Euro ergibt 60 Euro, 1 144 Euro ist über der Grenze. -/
theorem betrag_grenze_oben : betragZu 1143 = some 60 ∧ betragZu 1144 = none := by decide

set_option maxRecDepth 20000 in
/-- Lückenlos: jedes ganze Euro bis 1 143 hat genau einen Betrag. -/
theorem betrag_lueckenlos : ∀ n, n < 1144 → (betragZu n).isSome = true := by decide

/-- § 9a Abs 1, Grenzfall: Entfall am Ersten des Monats 3 zählt je nach Lesart zum Monat 2 oder 3. -/
theorem einstellung_erster_tag : letzterZahlungsmonat 3 true true = 2 ∧
    letzterZahlungsmonat 3 true false = 3 ∧ letzterZahlungsmonat 3 false true = 3 := by decide

/-- § 5 Abs 1 lit a und § 8 Abs 6: 119 vollendete Monate sind zahlbar; 120 Monate nur im Monat der Vollendung
(letzter zahlbarer Monat), danach nicht mehr. Ein Kind am Ersten des Monats hat zu Monatsbeginn schon 120. -/
theorem monat_zahlbar_grenze : alterZahlbar 119 false = true ∧ alterZahlbar 120 false = false ∧
    alterZahlbar 120 true = true ∧ alterZahlbar 121 true = false := by decide

/-- § 3 Abs 4: sechs Monate je Antrag sind zulässig, sieben nicht; 48 Monate insgesamt sind zulässig,
49 nicht. -/
theorem dauer_grenzen :
    antragsdauerZulaessig 6 = true ∧ antragsdauerZulaessig 7 = false ∧
    gesamtdauerZulaessig 42 6 = true ∧ gesamtdauerZulaessig 43 6 = false := by decide

/-- § 8 Abs 6: ein Antrag im Mai wirkt ab Juni. -/
example : beginnMonat 5 = 6 := by decide

/-- § 9a Abs 4: letzte Auszahlung 2024, Rückforderung am 31. Dezember 2027 noch nicht verjährt,
am 1. Jänner 2028 verjährt. -/
theorem verjaehrung_grenze : rueckforderungVerjaehrt 2024 2027 = false ∧
    rueckforderungVerjaehrt 2024 2028 = true := by decide

/-- Beispiel für einen bewilligten Zuschuss: zwei Erwachsene, zwei Kinder, 36 000 Euro im Jahr.
Monatlich 3 000 Euro, geteilt durch 2,8 ergibt 1 071 Euro pro Kopf; Stufe bis 1 143 Euro: 60 Euro. -/
example : monatsbetrag .zweiErwachsene 2 3600000 ⟨true, true, true, true, true, true, true⟩ = some 60 := by decide

/-- Beispiel für einen Ausschluss: dieselbe Familie, aber Hauptwohnsitz außerhalb Kärntens. -/
example : monatsbetrag .zweiErwachsene 2 3600000 ⟨true, false, true, true, true, true, true⟩ = none := by decide

/-- Über der Obergrenze: 60 000 Euro im Jahr, zwei Erwachsene, 2 778 Euro pro Kopf, kein Zuschuss. -/
example : monatsbetrag .zweiErwachsene 0 6000000 ⟨true, true, true, true, true, true, true⟩ = none := by decide

/-- Stichtag: vor dem 1. Jänner 2025 gibt das Modell keinen Betrag an. -/
example : monatsbetragAm (datumKey 2024 12 1) .zweiErwachsene 2 3600000 ⟨true, true, true, true, true, true, true⟩ = none := by decide

/-- Stichtag: am 1. Jänner 2025 gilt die Fassung, der Betrag ist 60 Euro. -/
example : monatsbetragAm (datumKey 2025 1 1) .zweiErwachsene 2 3600000 ⟨true, true, true, true, true, true, true⟩ = some 60 := by decide

/-- Stichtag: am 31. Dezember 2025 der Gesetzesbetrag, ab 1. Jänner 2026 der Verordnungsbetrag (112 Euro), 2027 keine Aussage. -/
example : monatsbetragAm (datumKey 2025 12 31) .zweiErwachsene 2 3600000 ⟨true, true, true, true, true, true, true⟩ = some 60
    ∧ monatsbetragAm (datumKey 2026 1 1) .zweiErwachsene 2 3600000 ⟨true, true, true, true, true, true, true⟩ = some 112
    ∧ monatsbetragAm (datumKey 2027 1 1) .zweiErwachsene 2 3600000 ⟨true, true, true, true, true, true, true⟩ = none := by
  decide

/-- Grenzen 2026: 1 188 Euro ergibt 62 Euro, 1 189 Euro ist über der Grenze; 367 Euro 279 Euro, 368 Euro 254 Euro. -/
theorem betrag2026_grenzen : betragZu2026 1188 = some 62 ∧ betragZu2026 1189 = none ∧
    betragZu2026 367 = some 279 ∧ betragZu2026 368 = some 254 := by decide

set_option maxRecDepth 20000 in
/-- Lückenlos 2026: jedes ganze Euro bis 1 188 hat genau einen Betrag. -/
theorem betrag2026_lueckenlos : ∀ n, n < 1189 → (betragZu2026 n).isSome = true := by decide

/-- 2025: Genau 1 143,50 Euro pro Kopf (zwei Erwachsene mit einem Kind, Gewicht 2,3; 31 560,60 Euro im Jahr) zählt,
ein Cent mehr Jahreseinkommen nicht. -/
theorem grenze_genau : betrag2025 3156060 230 = some 60 ∧ betrag2025 3156061 230 = none := by decide

end AustrianLawLean.KFFG.Familienzuschuss

-- Modultabelle: § 3 Abs 4, § 5 Abs 1, § 6 Abs 1 bis 3, § 8 Abs 6, § 9a K-FFG | `monatsbetrag`, `betrag_grenze_oben`, `monat_zahlbar_grenze`, `verjaehrung_grenze`, `kffg_auslauf_2027`
