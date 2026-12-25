import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WWFSG.Mietzins

/-!
# Kündigung und Fälligstellung des Wiener Förderungsdarlehens (§§ 13, 14 WWFSG)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 25. Dezember 2026, CC BY 4.0. Wiener Wohnbauförderungs- und
Wohnhaussanierungsgesetz (WWFSG; Gesetzesnummer 20000049) § 13 (`LWI40017124`, ab 1. Jänner 2025; frühere Fassung
`LWI40001184`), § 14 (`LWI40001185`).

Zitate:
* **§ 13 Abs 1 WWFSG (Einleitung):** „Im Darlehensvertrag ist vorzusehen, daß das Förderungsdarlehen unter Einhaltung einer
  Kündigungsfrist von mindestens sechs Monaten gekündigt wird, wenn der Schuldner“.
* **§ 13 Abs 1 Z 1 WWFSG:** „nach schriftlicher Mahnung trotz Gewährung einer angemessenen Frist ohne Vorliegen triftiger
  Gründe seinen Zahlungsverpflichtungen aus den Verträgen über das Förderungsdarlehen oder über sonstige zur Finanzierung des
  Bauvorhabens aufgenommene Darlehen nicht nachkommt“.
* **§ 13 Abs 1 Z 5 WWFSG:** „ohne Zustimmung des Landes Wohnungen zur Gänze oder zum Teil in Räume anderer Art umwandelt,
  sonst widmungswidrig verwendet, vereinigt oder trennt oder am Gebäude erhebliche wertvermindernde Änderungen vornimmt oder
  zuläßt“.
* **§ 13 Abs 1 Z 7 WWFSG:** „das Eigentum (Wohnungseigentum) am geförderten Objekt oder das Baurecht ohne Zustimmung des
  Landes durch Rechtsgeschäft unter Lebenden übertragen wurde“.
* **§ 13 Abs 2 Z 1 WWFSG (Einleitung):** „die Wohnung weder von der (künftigen) Eigentümerin oder dem (künftigen) Eigentümer
  bzw. der Mieterin oder dem Mieter noch von den ihr oder ihm nahestehenden Personen noch von ihren oder seinen
  Dienstnehmerinnen oder Dienstnehmern zur Befriedigung ihres dringenden Wohnbedürfnisses regelmäßig verwendet wird, es sei
  denn“.
* **§ 13 Abs 2 Z 3 WWFSG (Auszug):** „bei Mietwohnungen kann die Kündigung nur ausgesprochen werden, wenn sie dem
  Förderungswerber schriftlich angedroht wurde und innerhalb von 6 Monaten ab Androhung weder der Mieter das Recht an der
  bisherigen bzw. der anderen geförderten Wohnung aufgegeben noch der Förderungswerber das Mietverhältnis aufgekündigt hat“.
* **§ 13 Abs 2 Z 4 WWFSG:** „der Förderungswerber nicht innerhalb von sechs Monaten nach Vorliegen aller gesetzlichen und
  vertraglichen Voraussetzungen die zur Einverleibung des Eigentums erforderlichen Anträge stellt und die hiefür notwendigen
  Urkunden errichtet“.
* **§ 13 Abs 2 Z 5 WWFSG:** „Wohnungen oder Geschäftsräume nicht innerhalb von sechs Monaten nach Erteilung der
  baubehördlichen Benützungsbewilligung oder nach Räumung durch den Vorbenützer in Benützung genommen werden; bei Vorliegen
  wichtiger Gründe ist eine Erstreckung der Frist möglich“.
* **§ 13 Abs 3 WWFSG:** „Bei Wohnungen oder Geschäftsräumen, die nicht im Wohnungseigentum stehen, ist die Kündigung nur für
  den Teil des Förderungsdarlehens auszusprechen, der dem Verhältnis der Baukosten der Wohnung oder des Geschäftsraumes zu den
  Gesamtbaukosten aller geförderten Wohnungen und Geschäftsräume entspricht.“
* **§ 13 Abs 4 WWFSG:** „Für den Fall einer Kündigung ist im Darlehensvertrag vorzusehen, dass die aushaftenden
  Darlehensbeträge vom Eintritt des Kündigungsgrundes an mit 6 vH pro Jahr zu verzinsen sind.“
* **§ 13 Abs 5 WWFSG:** „Das Förderungsdarlehen kann ohne Kündigung fällig gestellt werden, wenn hinsichtlich der verpfändeten
  Liegenschaft oder eines Teiles derselben die Zwangsverwaltung oder die Zwangsversteigerung bewilligt wird oder über das
  Vermögen des Darlehensschuldners der Konkurs oder das Ausgleichsverfahren eröffnet wird und schutzwürdige Interessen von
  Wohnungsinhabern oder künftigen Wohnungsinhabern durch die Fälligstellung nicht gefährdet werden.“
* **§ 14 Abs 2 WWFSG:** „Die Zuschüsse sind einzustellen und nach Eintritt des Einstellungsgrundes ausbezahlte Zuschüsse unter
  sinngemäßer Anwendung des § 13 zurückzufordern, wenn 1. Kündigungsgründe des § 13 vorliegen oder 2. das Darlehen gemäß § 6
  Abs. 2 nicht bestimmungsgemäß verwendet wurde.“
* **§ 14 Abs 4 WWFSG:** „Die Baukostenzuschüsse sind in sinngemäßer Anwendung des § 13 zurückzufordern, wenn Gründe des Abs. 2
  vorliegen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 13 gilt in dieser Fassung seit dem 1. Jänner 2025. Die frühere Fassung (`LWI40001184`, seit 1. Jänner 2014 im RIS) kennt bei
Abs 2 Z 1 nur die Abwesenheit des Wohnungsinhabers und die Überlassung an behinderte Menschen durch einen Verein, nicht die
Ausnahmen für gemeinnützige Einrichtungen, die Stadt Wien und Baugruppen. LGBl. für Wien Nr. 42/2024 (Art. II, gelesen am
25. Dezember 2026) hat § 13 Abs 2 Z 1 neu gefasst; nach Abs 2 gelten für alle bei Inkrafttreten bereits zugesicherten
Förderungen die bisherigen Bestimmungen. `nichtverwendung` nimmt deshalb den Tag der Beurteilung und den Tag der Zusicherung;
die neuen Ausnahmen wirken nur, wenn beide ab dem 1. Jänner 2025 liegen. Vor dem 1. Jänner 2014 und vor der Zusicherung
antwortet es `none`. LGBl. für Wien Nr. 69/2018 (Art. VII) betrifft die §§ 13 und 14 nicht. Die übrigen Gründe (Abs 1, Abs 2
Z 2 bis 6), Abs 3 bis 5 und § 14 lauten in den gelesenen Fassungen seit 2014 gleich und nehmen keinen Tag: Ihre Antworten
gelten für Sachverhalte seit dem 1. Jänner 2014, für ältere sagt das Modul nichts.

## Rechtsprechung

Abgefragt (RIS, 25. Dezember 2026): Norm `Wohnbauförderungs- und WohnhaussanierungsG Wr 1989 §13` bei Justiz, VwGH und VfGH ohne
Treffer, ebenso `WohnhaussanierungsG Wr 1989 §13`; die Suchworte `WWFSG` bei Justiz und VwGH bringen keinen Rechtssatz zu §§ 13, 14.

## Befunde

* **Das Gesetz bindet den Vertrag, nicht unmittelbar den Schuldner:** § 13 Abs 1 und 2 sagen, was im Darlehensvertrag
  vorzusehen ist. Das Modell sagt, ob ein Grund vorliegt, den der Vertrag als Kündigungsgrund vorsehen muss; ob der Vertrag ihn
  enthält und ob gekündigt wird, ist nicht Gegenstand.
* **Zwei Lesarten beim letzten Halbsatz des Abs 5** (`faelligstellung_offen_versteigerung`): Ob die Schutzklausel auch
  für Zwangsverwaltung und Zwangsversteigerung gilt, lässt der Satz offen.
* **Die neuen Ausnahmen gelten nur für Förderungen, die ab 2025 zugesichert wurden** (`ausnahme_neu_ab_2025`, lit c bis e).
* **Insolvenz und Zwangsvollstreckung:** § 13 Abs 5 regelt nur die Fälligstellung nach dem Darlehensvertrag. Daneben gelten nach
  § 14 Abs 2 IO noch nicht fällige Forderungen ‚im Insolvenzverfahren als fällig‘ (`IO.ForderungenMitverpflichtete`): Ein `nein`
  dieses Moduls bei Konkurs sagt nicht, dass die Forderung dort nicht fällig wäre. Ob § 25b Abs 2 IO (Unzulässigkeit einer
  Auflösung für den Fall der Insolvenzeröffnung, `IO.Vertragserfuellung`) eine solche Klausel im Förderungsvertrag erfasst, ist
  nicht geprüft. *Lesart:* ‚Konkurs‘ und ‚Ausgleichsverfahren‘ meinen heute die Verfahren der Insolvenzordnung, das Ausgleichs-
  verfahren am ehesten das Sanierungsverfahren (die Überleitung der Reform 2010 ist hier nicht nachgelesen).

**Lesarten und Annahmen:** (1) *Lesart:* Die sechs Monate der Z 3 bis 5 werden nach § 902 Abs 2 ABGB gerechnet; endet die Frist
an einem Samstag, Sonntag oder Feiertag, ist die Verschiebung offen. (2) *Lesart:* Bei Z 5 führt ein wichtiger Grund nicht schon
zur Erstreckung („möglich“): Das Ergebnis ist dann offen. (3) *Lesart:* Bei Abs 1 Z 5 macht die Zustimmung des Landes die
Umwandlung, Vereinigung und Trennung zulässig; ob sie auch wertmindernde Änderungen deckt, ist offen. (4) *Lesart:* Die
Verzinsung nach Abs 4 rechnet das Modell nur für volle Jahre; für angebrochene Jahre sagt das Gesetz keine Zählweise. (5)
*Lesart:* Ein am Tag des Eintritts des Einstellungsgrundes gezahlter Zuschuss ist nicht „nach Eintritt“ ausbezahlt.

## Nicht modelliert

* Fälligkeit nach der Insolvenzordnung (§ 14 Abs 2, § 25b Abs 2 IO), siehe Befunde.
* § 13 Abs 1 Z 2 bis 4, 6 und 8 als eigene Tatsachenprüfung über die Eingabe hinaus (Bedingungen der Zusicherung, Erhaltung,
  Versicherung, Zutritt sind Eingaben), § 12 Abs 3, § 21 Abs 3 Wohnbauförderungsgesetz 1984.
* Die Kündigungserklärung selbst, ihr Zugang und ihre Form; die Verlängerung einer Frist aus wichtigem Grund.
* § 13 Abs 2 Z 3 bei Eigentum (ohne Androhung), § 15 Abs 2 Z 2 (Rückforderung nichtrückzahlbarer Beiträge unter sinngemäßer
  Anwendung des § 13).
* § 14 Abs 1, 3, 5 und 6 (Gewährung und Höhe der Zuschüsse, Verordnungsermächtigung, Entgelte gemeinnütziger Bauvereinigungen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13, 14 WWFSG (Kündigung, Fälligstellung, Rückforderung von Zuschüssen) | `kuendigungsfrist_mindestens_sechs`, `ausnahme_neu_ab_2025`, `faelligstellung_offen_versteigerung`

namespace AustrianLawLean.WWFSG.Darlehenskuendigung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)
open AustrianLawLean.WWFSG.Mietzins (inkraft2025)

/-- Seit diesem Tag steht § 13 in den gelesenen Fassungen im RIS. -/
def inkraftRis : Datum := ⟨2014, 1, 1⟩

/-! ## Die Gründe des Abs 1 (§ 13 Abs 1 Z 1 bis 8) -/

/-- Wann gezahlt wurde, gemessen an der gewährten angemessenen Frist (§ 13 Abs 1 Z 1). -/
inductive Zahlung where
  | bisFristende
  /-- Erst nach Ablauf der Frist. -/
  | verspaetet
  | nicht
  deriving DecidableEq, Repr

/-- Ein Kündigungsgrund nach § 13 Abs 1. -/
inductive Grund1 where
  /-- Z 1: Zahlungsverzug trotz schriftlicher Mahnung. -/
  | zahlung (schriftlichGemahnt : Bool) (fristAngemessen : Wertung) (fristAbgelaufen : Bool) (triftigeGruende : Wertung)
      (bezahlt : Zahlung)
  /-- Z 2, 3, 4, 6, 8: Die Verpflichtung ist verletzt (Tatsache). -/
  | verletzung (nichtErfuellt : Wertung)
  /-- Z 5: Umwandlung, widmungswidrige Verwendung, Vereinigung, Trennung. -/
  | umwidmung (vorgenommen : Bool) (zustimmungDesLandes : Bool)
  /-- Z 5: erhebliche wertvermindernde Änderungen. -/
  | wertminderung (erheblich : Wertung) (zustimmungDesLandes : Bool)
  /-- Z 7: Übertragung des Eigentums oder Baurechts. -/
  | uebertragung (unterLebenden : Bool) (zustimmungDesLandes : Bool)
  deriving Repr

/-- § 13 Abs 1: Liegt ein Grund vor, den der Vertrag als Kündigungsgrund vorsehen muss? *Lesart* zu Z 1: Nach verspäteter
    Zahlung ist offen, ob der eingetretene Grund fortbesteht. -/
def grundVorhanden1 : Grund1 → Wertung
  | .zahlung gemahnt frist abgelaufen triftig bezahlt =>
      if !gemahnt || !abgelaufen || bezahlt = .bisFristende then .nein
      else
        let verzug := Wertung.und frist (Wertung.nicht triftig)
        if bezahlt = .verspaetet then Wertung.und verzug .offen else verzug
  | .verletzung n => n
  | .umwidmung v z => Wertung.ofBool (v && !z)
  | .wertminderung e z => if z then Wertung.und e .offen else e
  | .uebertragung u z => Wertung.ofBool (u && !z)

/-- Z 1, beide Seiten: gemahnt, angemessene Frist abgelaufen, keine triftigen Gründe, nicht bezahlt: Grund; während der Frist
    und bei rechtzeitiger Zahlung keiner; bei verspäteter Zahlung offen. -/
example : grundVorhanden1 (.zahlung true .ja true .nein .nicht) = .ja ∧
    grundVorhanden1 (.zahlung true .ja true .nein .bisFristende) = .nein ∧
    grundVorhanden1 (.zahlung true .ja true .nein .verspaetet) = .offen ∧
    grundVorhanden1 (.zahlung true .ja true .ja .verspaetet) = .nein ∧
    grundVorhanden1 (.zahlung true .ja false .nein .nicht) = .nein ∧
    grundVorhanden1 (.zahlung false .ja true .nein .nicht) = .nein ∧
    grundVorhanden1 (.zahlung true .ja true .ja .nicht) = .nein ∧
    grundVorhanden1 (.zahlung true .offen true .nein .nicht) = .offen := by
  decide

/-- Z 5 und 7: ohne Zustimmung Grund, mit Zustimmung keiner; die wertmindernde Änderung mit Zustimmung bleibt offen. -/
example : grundVorhanden1 (.umwidmung true false) = .ja ∧ grundVorhanden1 (.umwidmung true true) = .nein ∧
    grundVorhanden1 (.wertminderung .ja true) = .offen ∧ grundVorhanden1 (.wertminderung .nein true) = .nein ∧
    grundVorhanden1 (.uebertragung false false) = .nein ∧ grundVorhanden1 (.uebertragung true false) = .ja := by decide

/-! ## Dringendes Wohnbedürfnis (§ 13 Abs 2 Z 1) -/

/-- Die Ausnahmen des § 13 Abs 2 Z 1. -/
inductive Ausnahme where
  /-- lit a: vorübergehende Abwesenheit wegen Krankheit, Erholung, Kur, Unterricht oder zwingender beruflicher Gründe. -/
  | abwesend (voruebergehend ausGenanntemGrund : Wertung)
  /-- lit b: von einem Verein für Menschen mit Behinderung angemietet und ihnen überlassen. -/
  | behindertenverein
  /-- lit c: von Einrichtungen mit Sitz im Inland angemietet, die nach Satzung oder sonstiger Rechtsgrundlage und tatsächlicher
      Geschäftsführung ausschließlich und unmittelbar gemeinnützigen, mildtätigen oder kirchlichen Zwecken dienen, und deren
      betreutem Personenkreis überlassen (ab 2025). -/
  | gemeinnuetzig
  /-- lit d: von der Stadt Wien angemietet und Betreuten überlassen (ab 2025). -/
  | stadtWien
  /-- lit e: von einer Baugruppe angemietet und ihren Mitgliedern überlassen (ab 2025). -/
  | baugruppe
  /-- Keine der Ausnahmen. -/
  | keine
  deriving Repr

/-- § 13 Abs 2 Z 1: Wirkt die Ausnahme am Beurteilungstag? lit c bis e nur, wenn Beurteilungstag und Zusicherung ab dem
    1. Jänner 2025 liegen (LGBl. für Wien Nr. 42/2024 Art. II). -/
def ausnahmeWirkt (tag zusicherung : Datum) : Ausnahme → Wertung
  | .abwesend v g => Wertung.und v g
  | .behindertenverein => .ja
  | .gemeinnuetzig | .stadtWien | .baugruppe => Wertung.ofBool (Datum.le inkraft2025 tag && Datum.le inkraft2025 zusicherung)
  | .keine => .nein

/-- § 13 Abs 2 Z 1: Liegt der Grund der Nichtverwendung vor? `regelmaessigVerwendet` meint durch Eigentümer, Mieter,
    Nahestehende oder Dienstnehmer zur Befriedigung ihres dringenden Wohnbedürfnisses; `zusicherung`: Tag der Zusicherung der
    Förderung. `none` vor 2014 und vor der Zusicherung. -/
def nichtverwendung (tag zusicherung : Datum) (regelmaessigVerwendet : Wertung) (a : Ausnahme) : Option Wertung :=
  if Datum.lt tag inkraftRis || Datum.lt tag zusicherung then none
  else some (Wertung.und (Wertung.nicht regelmaessigVerwendet) (Wertung.nicht (ausnahmeWirkt tag zusicherung a)))

/-- **Satz (neue Ausnahmen):** Die nach lit c, d oder e überlassene, ungenutzte Wohnung ist bei einer Zusicherung vor 2025 auch
    2026 ein Grund, bei einer Zusicherung ab 2025 keiner. -/
theorem ausnahme_neu_ab_2025 :
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2024, 12, 31⟩ .nein .stadtWien = some .ja ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ .nein .stadtWien = some .nein ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2024, 12, 31⟩ .nein .gemeinnuetzig = some .ja ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ .nein .gemeinnuetzig = some .nein ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2024, 12, 31⟩ .nein .baugruppe = some .ja ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2025, 1, 1⟩ .nein .baugruppe = some .nein := by
  decide

/-- Wer selbst regelmäßig wohnt, gibt keinen Grund; die Abwesenheit entlastet nur, wenn sie vorübergehend ist und einen der genannten
    Gründe hat. Die Abwesenheit und der Verein entlasten auch bei alter Zusicherung. -/
example : nichtverwendung ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .ja .keine = some .nein ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .nein (.abwesend .ja .ja) = some .nein ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .nein (.abwesend .nein .ja) = some .ja ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .nein (.abwesend .ja .nein) = some .ja ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .nein (.abwesend .offen .ja) = some .offen ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2020, 1, 1⟩ .nein .behindertenverein = some .nein ∧
    nichtverwendung ⟨2013, 12, 31⟩ ⟨2010, 1, 1⟩ .nein .keine = none ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2026, 1, 2⟩ .nein .keine = none ∧
    nichtverwendung ⟨2026, 1, 1⟩ ⟨2026, 1, 1⟩ .nein .keine = some .ja := by decide

/-- Die Ränder 1. Jänner 2014 (gelesene Fassung) und 1. Jänner 2025 (neue Ausnahmen). -/
example : nichtverwendung ⟨2014, 1, 1⟩ ⟨2010, 1, 1⟩ .nein .keine = some .ja ∧
    nichtverwendung ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ .nein .stadtWien = some .nein := by decide

/-- Ist der Beurteilungstag vor 2025, wirken die neuen Ausnahmen auch bei sonst neuem Recht nicht. -/
example : nichtverwendung ⟨2024, 12, 31⟩ ⟨2024, 1, 1⟩ .nein .stadtWien = some .ja := by decide

/-- § 13 Abs 2 Z 2: Geschäftsräume werden nicht regelmäßig zu geschäftlichen Zwecken verwendet. -/
def geschaeftsraumUngenutzt (regelmaessigGeschaeftlich : Wertung) : Wertung := Wertung.nicht regelmaessigGeschaeftlich

/-! ## Fristen der Z 3 bis 5 -/

/-- Ende einer sechsmonatigen Frist ab `beginn`. -/
def sechsMonate (beginn : Datum) : Datum := Datum.plusMonate beginn 6

/-- Ist die Frist von sechs Monaten am `tag` abgelaufen, ohne dass gehandelt wurde? `erledigt` ist der Tag der Handlung; eine
    Handlung erst nach `tag` zählt am `tag` noch nicht. -/
def fristVersaeumt (beginn : Datum) (erledigt : Option Datum) (tag : Datum) : Wertung :=
  let bisher := match erledigt with
    | some e => if Datum.lt tag e then tag else e
    | none => tag
  Wertung.nicht (rechtzeitigMitOderOhneVerschiebung (sechsMonate beginn) bisher)

/-- § 13 Abs 2 Z 3 (Mietwohnung): Die Kündigung ist möglich, wenn der Grundtatbestand erfüllt ist (`tatbestand`: bisherige
    Wohnung entgegen § 21 Abs 3 WBFG 1984 nicht aufgegeben oder Rechte an einer anderen geförderten Wohnung erworben),
    schriftlich angedroht wurde und innerhalb von sechs Monaten weder der Mieter aufgegeben noch der Förderungswerber
    aufgekündigt hat. `unbeachtlich`: Rechte an einer ungeförderten oder gefördert sanierten Wohnung, die wegen der Entfernung
    zur Wiener Arbeitsstätte auf Dauer ungeeignet ist; nur solche müssen nicht aufgegeben werden. -/
def zweiteWohnung (tatbestand : Wertung) (angedroht : Option Datum) (aufgabeOderKuendigung : Option Datum)
    (unbeachtlich : Wertung) (tag : Datum) : Wertung :=
  match angedroht with
  | none => .nein
  | some a => Wertung.und tatbestand
      (Wertung.und (fristVersaeumt a aufgabeOderKuendigung tag) (Wertung.nicht unbeachtlich))

/-- Androhung am 2. März 2026 (Montag): am 2. September noch keine Kündigung, am 3. September schon; die Aufgabe am letzten Tag
    wahrt die Frist; eine spätere Aufgabe ändert nichts am Stand davor. -/
example : zweiteWohnung .ja (some ⟨2026, 3, 2⟩) none .nein ⟨2026, 9, 2⟩ = .nein ∧
    zweiteWohnung .ja (some ⟨2026, 3, 2⟩) none .nein ⟨2026, 9, 3⟩ = .ja ∧
    zweiteWohnung .ja (some ⟨2026, 3, 2⟩) (some ⟨2026, 9, 2⟩) .nein ⟨2026, 12, 1⟩ = .nein ∧
    zweiteWohnung .ja (some ⟨2026, 3, 2⟩) (some ⟨2026, 11, 2⟩) .nein ⟨2026, 4, 1⟩ = .nein ∧
    zweiteWohnung .nein (some ⟨2026, 3, 2⟩) none .nein ⟨2026, 12, 1⟩ = .nein ∧
    zweiteWohnung .ja (some ⟨2026, 3, 2⟩) none .ja ⟨2026, 12, 1⟩ = .nein ∧
    zweiteWohnung .ja none none .nein ⟨2026, 12, 1⟩ = .nein := by decide

/-- § 13 Abs 2 Z 4: Anträge zur Einverleibung und die notwendigen Urkunden binnen sechs Monaten nach Vorliegen aller
    Voraussetzungen; `antrag` ist der Tag, an dem beides vorliegt. -/
def antragVersaeumt (voraussetzungenDa : Datum) (antrag : Option Datum) (tag : Datum) : Wertung :=
  fristVersaeumt voraussetzungenDa antrag tag

/-- § 13 Abs 2 Z 5: Benützung binnen sechs Monaten ab Benützungsbewilligung oder Räumung; bei wichtigen Gründen ist die
    Erstreckung nur möglich, nicht schon gegeben. -/
def benuetzungVersaeumt (bewilligungOderRaeumung : Datum) (benuetztAb : Option Datum) (wichtigeGruende : Wertung)
    (tag : Datum) : Wertung :=
  match wichtigeGruende with
  | .nein => fristVersaeumt bewilligungOderRaeumung benuetztAb tag
  | _ => Wertung.und (fristVersaeumt bewilligungOderRaeumung benuetztAb tag) .offen

/-- Ohne wichtige Gründe nach Ablauf versäumt; mit ihnen ist es offen. -/
example : benuetzungVersaeumt ⟨2026, 3, 2⟩ none .nein ⟨2026, 9, 3⟩ = .ja ∧
    benuetzungVersaeumt ⟨2026, 3, 2⟩ none .ja ⟨2026, 9, 3⟩ = .offen ∧
    benuetzungVersaeumt ⟨2026, 3, 2⟩ none .nein ⟨2026, 9, 2⟩ = .nein := by decide

/-- § 13 Abs 2 Z 6: höherer Mietzins als gesetzlich zulässig oder Umgehung. -/
def ueberhoehterMietzins (vermietetZuHoch umgehung : Wertung) : Wertung := Wertung.oder vermietetZuHoch umgehung

/-! ## Kündigungsfrist, Teilbetrag, Zinsen (§ 13 Abs 1, 3, 4) -/

/-- § 13 Abs 1 und 2: frühestes Ende der Kündigungsfrist: mindestens sechs Monate ab Zugang, länger nach dem Vertrag. -/
def fruehestesEnde (zugang : Datum) (vertragsMonate : Nat) : Datum := Datum.plusMonate zugang (max vertragsMonate 6)

/-- **Satz (Mindestfrist):** Für einen gültigen Zugangstag ab 2000 liegt das früheste Ende nie vor dem Ende der sechs Monate ab
    Zugang, was immer der Vertrag sagt. -/
theorem kuendigungsfrist_mindestens_sechs (z : Datum) (hz : z.gueltig = true) (h2000 : 2000 ≤ z.jahr) (n : Nat) :
    Datum.toTag (Datum.plusMonate z 6) ≤ Datum.toTag (fruehestesEnde z n) :=
  Datum.plusMonate_mono_monate z 6 (max n 6) hz h2000 (by omega)

example : Datum.toTag (Datum.plusMonate ⟨2026, 1, 15⟩ 6) ≤ Datum.toTag (fruehestesEnde ⟨2026, 1, 15⟩ 3) :=
  kuendigungsfrist_mindestens_sechs ⟨2026, 1, 15⟩ (by decide) (by decide) 3

example : fruehestesEnde ⟨2026, 1, 15⟩ 3 = ⟨2026, 7, 15⟩ ∧ fruehestesEnde ⟨2026, 1, 15⟩ 9 = ⟨2026, 10, 15⟩ := by decide

/-- § 13 Abs 3: Bei nicht im Wohnungseigentum stehenden Wohnungen ist nur der Teil nach den Baukosten zu kündigen
    (abgerundet). `none` bei Wohnungseigentum (hier nicht geregelt) oder ohne Gesamtbaukosten. -/
def kuendigungsTeil (imWohnungseigentum : Bool) (aushaftung baukostenWohnung gesamtbaukosten : Nat) : Option Nat :=
  if imWohnungseigentum || gesamtbaukosten = 0 then none
  else some (aushaftung * baukostenWohnung / gesamtbaukosten)

/-- **Satz (nie mehr als das Darlehen):** Ist die Wohnung Teil der Gesamtbaukosten, ist der Teil höchstens die Aushaftung. -/
theorem kuendigungsTeil_le (a w g : Nat) (h : w ≤ g) (t : Nat) (ht : kuendigungsTeil false a w g = some t) : t ≤ a := by
  unfold kuendigungsTeil at ht
  split at ht
  · cases ht
  · rename_i hn
    have hg : g ≠ 0 := by simpa using hn
    cases ht
    calc a * w / g ≤ a * g / g := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
      _ = a := Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hg)

example : (250000 : Nat) ≤ 1000000 :=
  kuendigungsTeil_le 1000000 500000 2000000 (by decide) 250000 (by decide)

/-- § 13 Abs 4: Zinsen (6 vH je Jahr) für `jahre` volle Jahre ab dem Eintritt des Kündigungsgrundes. -/
def zinsenVolleJahre (aushaftung jahre : Nat) : Nat := aushaftung * 6 * jahre / 100

/-- **Satz (mehr Jahre, nicht weniger Zinsen).** -/
theorem zinsen_monoton (a j j' : Nat) (h : j ≤ j') : zinsenVolleJahre a j ≤ zinsenVolleJahre a j' :=
  Nat.div_le_div_right (Nat.mul_le_mul_left _ h)

example : zinsenVolleJahre 1000000 2 ≤ zinsenVolleJahre 1000000 3 := zinsen_monoton 1000000 2 3 (by decide)
example : zinsenVolleJahre 1000000 2 = 120000 := by decide

/-! ## Fälligstellung ohne Kündigung (§ 13 Abs 5) -/

/-- Der Anlass des § 13 Abs 5. -/
inductive Anlass where
  | zwangsverwaltungOderVersteigerung
  | konkursOderAusgleich
  | kein
  deriving DecidableEq, Repr

/-- § 13 Abs 5: Kann ohne Kündigung fällig gestellt werden? Bei Konkurs nur, wenn schutzwürdige Interessen nicht gefährdet
    werden; bei Zwangsverwaltung oder -versteigerung ist bei Gefährdung offen, ob dieser Halbsatz auch dort gilt. Die Antwort
    betrifft nur diese Vertragsbefugnis, nicht die Fälligkeit nach § 14 Abs 2 IO (siehe Kopf). -/
def faelligstellbar (anlass : Anlass) (interessenGefaehrdet : Wertung) : Wertung :=
  match anlass with
  | .kein => .nein
  | .konkursOderAusgleich => Wertung.nicht interessenGefaehrdet
  | .zwangsverwaltungOderVersteigerung => Wertung.oder (Wertung.nicht interessenGefaehrdet) .offen

/-- **Satz (offener Halbsatz):** Bei Zwangsversteigerung mit Gefährdung ist das Ergebnis offen, beim Konkurs nein. -/
theorem faelligstellung_offen_versteigerung :
    faelligstellbar .zwangsverwaltungOderVersteigerung .ja = .offen ∧ faelligstellbar .konkursOderAusgleich .ja = .nein ∧
    faelligstellbar .zwangsverwaltungOderVersteigerung .nein = .ja ∧ faelligstellbar .kein .nein = .nein := by decide

/-! ## Zuschüsse (§ 14 Abs 2 und 4) -/

/-- § 14 Abs 2: Zurückzufordern sind die nach dem Eintritt des Einstellungsgrundes ausbezahlten Zuschüsse (Tag nach dem
    Eintritt und später). Liste aus Zahltag und Cent; `eintritt = none`: kein Grund. -/
def rueckzufordern (eintritt : Option Datum) (zahlungen : List (Datum × Nat)) : Nat :=
  match eintritt with
  | none => 0
  | some e => ((zahlungen.filter (fun z => Datum.lt e z.1)).map Prod.snd).sum

/-- **Satz (nie mehr als ausbezahlt).** -/
theorem rueckzufordern_le (e : Option Datum) (z : List (Datum × Nat)) : rueckzufordern e z ≤ (z.map Prod.snd).sum := by
  unfold rueckzufordern
  cases e with
  | none => exact Nat.zero_le _
  | some e =>
    induction z with
    | nil => simp
    | cons a t ih =>
      simp only [List.filter_cons, List.map_cons, List.sum_cons]
      split
      · simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add_left ih _
      · exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- Muster mit Zahlung vor, am und nach dem Eintritt am 1. Juli 2025: zurück nur die spätere. -/
def beispielZahlungen : List (Datum × Nat) := [(⟨2025, 6, 1⟩, 100), (⟨2025, 7, 1⟩, 200), (⟨2025, 8, 1⟩, 300)]

example : rueckzufordern (some ⟨2025, 7, 1⟩) beispielZahlungen = 300 ∧ rueckzufordern none beispielZahlungen = 0 := by decide
example : rueckzufordern (some ⟨2025, 7, 1⟩) beispielZahlungen ≤ 600 := rueckzufordern_le _ _

/-- § 14 Abs 4: Baukostenzuschüsse sind zurückzufordern, wenn Gründe des Abs 2 vorliegen (Kündigungsgrund nach § 13 oder
    nicht bestimmungsgemäße Verwendung des Darlehens nach § 6 Abs 2). -/
def baukostenzuschussRueck (kuendigungsgrund zweckwidrig : Wertung) : Wertung := Wertung.oder kuendigungsgrund zweckwidrig

example : baukostenzuschussRueck .nein .ja = .ja ∧ baukostenzuschussRueck .nein .nein = .nein ∧
    baukostenzuschussRueck .offen .nein = .offen := by decide

end AustrianLawLean.WWFSG.Darlehenskuendigung
