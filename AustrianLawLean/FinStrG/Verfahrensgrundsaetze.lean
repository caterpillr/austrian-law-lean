import AustrianLawLean.BAO.Fristen
import AustrianLawLean.FinStrG.Zustaendigkeit
import AustrianLawLean.Grundlagen.Fristende

/-!
# Grundsätze des Finanzstrafverfahrens (§§ 54, 56 bis 57 FinStrG)

Fassung: RIS, geltende Fassung am 23. Dezember 2026, CC BY 4.0. § 54 `NOR40205278`, § 56 `NOR40273563`, § 56a `NOR40246340`, § 56b `NOR40224326`, § 57 `NOR40267247`.

* **§ 54 Abs 5:** Stellt die Staatsanwaltschaft nach § 202 Abs 1 ein oder endet das gerichtliche Verfahren „durch eine Entscheidung, die auf der Ablehnung der Zuständigkeit beruht (Unzuständigkeitsentscheidung)“, „so hat die Finanzstrafbehörde das Finanzstrafverfahren fortzusetzen; einer Bestrafung darf aber kein höherer strafbestimmender Wertbetrag zugrunde gelegt werden, als er der finanzstrafbehördlichen Zuständigkeit entspricht.“
* **§ 54 Abs 6:** „Wird das gerichtliche Verfahren anders als durch Unzuständigkeitsentscheidung rechtskräftig beendet, so hat die Finanzstrafbehörde ihr Verfahren endgültig einzustellen.“
* **§ 56 Abs 2:** „Eine automationsunterstützte Übermittlung von Anbringen an die Finanzstrafbehörde ist nur insoweit zulässig, als dies in einer Verordnung des Bundesministers für Finanzen unter Bestimmung der Übermittlungsmodalität ausdrücklich zugelassen wird.“
* **§ 56 Abs 5 Z 4:** Die Behörde kann von der Verfolgung eines Verbandes absehen, wenn sie „verzichtbar erscheint, es sei denn, dass die Verfolgung geboten ist“.
* **§ 56a Abs 1:** Eine Aufnahme ist zulässig, „wenn die vernommene Person ausdrücklich darüber informiert worden ist und die Vernehmung zur Gänze aufgenommen wird“.
* **§ 56b Abs 1a:** Außerhalb eines Amtsraums kann vernommen werden, wer „wegen Krankheit, Gebrechlichkeit oder wegen eines sonstigen begründeten Hindernisses nicht in der Lage“ ist zu kommen, „jeweils in Anwesenheit eines Organs der Finanzstrafbehörde“.
* **§ 57 Abs 3:** Die Information „darf nur so lange unterbleiben, als besondere Umstände befürchten lassen, dass ansonsten der Zweck der Ermittlungen gefährdet wäre“.
* **§ 57 Abs 4a lit a:** „Ein diesbezüglicher Antrag ist spätestens eine Woche vor Beginn der Amtshandlung einzubringen.“
* **§ 57 Abs 6:** „Der Antrag ist innerhalb von zwei Jahren ab Eintritt der Verpflichtung der Behörde zur Vornahme der Verfahrenshandlung zu stellen. Wegen der Säumigkeit eines Spruchsenates oder eines Vorsitzenden des Spruchsenates ist ein Fristsetzungsantrag nicht zulässig.“
* **§ 57 Abs 8:** „Nach rechtswirksamer Beendigung eines Finanzstrafverfahrens ist die neuerliche Verfolgung desselben Verdächtigen wegen derselben Tat unzulässig.“

Früher: § 54 `NOR40144878` (bis 14. August 2018; davor `NOR40123236`, `NOR40088715`), § 56 `NOR40178607` (seit 29. Dezember 2015 mit dem Satz über elektronische Eingaben), § 56a `NOR40205298`, § 56b `NOR40205299` (bis Ende 2020 mit anderen Voraussetzungen), § 57 `NOR40088716` (seit 2008 mit Abs 5 bis 8), `NOR40154149` (Übersetzungshilfe seit 1. August 2013), `NOR40154151` (2014, Antrag an das Bundesministerium), `NOR40166768` (Zwei-Jahres-Frist seit 30. Dezember 2014).

## Rechtsprechung

Abfragen am 23. Dezember 2026 nach Norm: § 54 (Justiz 9, VwGH 24), § 56 (VwGH 57, zwanzig gelesen), § 57 (VwGH 24, VfGH 1), § 56b (VwGH 0). Volltext: »§ 54 FinStrG« (Justiz 10), »§ 57 Abs. 6« (VwGH 5), »§ 57 Abs. 8« (VwGH 0). Das Bundesfinanzgericht ist nicht durchsucht.

* **VwGH 2002/13/0222** (Rechtssatz 8): Eine Unzuständigkeitsentscheidung ist nur ein Freispruch, »dessen Urteilssatz den Ausdruck "wegen Unzuständigkeit" oder zumindest den Hinweis auf § 214 FinStrG enthält«; jeder andere Freispruch beendet auch das Verfahren der Behörde, »wenn das ihr zur Ahndung zugewiesene Delikt zu der vom Freispruch erfassten Tat in einem solchen Verhältnis steht, dass einer der beiden Deliktstypen den Unrechts- und Schuldgehalt des Täterverhaltens vollständig erschöpft«. So rechnet `folgeFuerBehoerde`; steht das Delikt nicht in diesem Verhältnis, ist das Ergebnis `offen`. Der OGH sieht im Hinweis auf § 214 »nur eine besondere Art von Anzeige« (**OGH RS0120367**).
* **VwGH 99/15/0142:** Nach dem Unzuständigkeitsurteil ist die Fortsetzung »Pflicht der Behörde«; Art 4 des 7. Zusatzprotokolls zur EMRK steht nicht entgegen.
* **VwGH 95/13/0291:** § 54 gilt »für jede Lage dieses Verfahrens«, auch im Rechtsmittelverfahren.
* **VwGH Ra 2023/16/0016:** »Einer E-Mail kommt die Eigenschaft eines Anbringens oder einer Eingabe nicht zu«; zugelassen sind FinanzOnline (FOnV 2006) und Telefax (TelekopieV). **VwGH 2011/16/0143:** Auf einem nicht zugelassenen Weg eingebracht, »gilt es als nicht eingebracht«.
* **VwGH 2011/16/0229:** Dass die Akten nicht mehr auffindbar sind, befreit nicht von der Pflicht, eine Frist zu setzen. **VwGH 2011/16/0230:** Ist die Behörde nicht säumig, wird der Antrag zurückgewiesen.
* **VwGH 88/16/0066:** Wird über die Möglichkeit, einen Senat zu beantragen, nicht belehrt, ist das ein »schwerer Verfahrensfehler«.

## Befunde

* **Nach der Rückkehr vom Gericht ist der Betrag gedeckelt** (`nach_rueckkehr_nie_gericht`): Auch wenn die Behörde später mehr feststellt, darf sie höchstens 150 000 Euro (Zoll 75 000 Euro) zugrunde legen.
* **Gegen den Spruchsenat gibt es seit 30. Dezember 2014 keinen Fristsetzungsantrag** (`finstrg_fristsetzungsantrag_beispiele`), und nach zwei Jahren auch gegen die Behörde nicht mehr.
* **Übersetzte Akten und einen Dolmetscher für das Gespräch mit dem Verteidiger gibt es nur vor dem Spruchsenat und im Rechtsmittelverfahren** (`uebersetzungshilfe_beispiele`).

## Nicht modelliert

* Ob eine Einstellung der Staatsanwaltschaft aus anderen Gründen als § 202 Abs 1 das Verfahren der Behörde beendet, sagt § 54 nicht; Ergebnis `offen`.
* § 57 Abs 5 (Verhältnismäßigkeit), Abs 7 (Unschuldsvermutung), der Inhalt der Niederschrift nach § 56a Abs 2, Zustellungen (§ 56 Abs 3) und die übrigen Verfahrensrechte der Verbände (§ 56 Abs 5 Z 1 bis 3).
* Ob vor 30. Dezember 2014 ein Antrag wegen der Säumnis des Spruchsenates möglich war: `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 54, 56, 56a, 56b, 57 FinStrG (Behörde und Gericht, Anbringen, Videovernehmung, Übersetzung, Säumnis), VwGH 2002/13/0222, Ra 2023/16/0016 | `nach_rueckkehr_nie_gericht`, `wertbetrag_nach_rueckkehr_beispiele`, `eingebracht_beispiele`, `uebersetzungshilfe_beispiele`, `finstrg_fristsetzungsantrag_beispiele`

namespace AustrianLawLean.FinStrG.Verfahrensgrundsaetze

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Datum (plusJahre)
open AustrianLawLean.Grundlagen.Wertung
open Geltung (seit)
open Zustaendigkeit (Grenzen Art)

/-! ## Behörde und Gericht (§ 54) -/

/-- Wie das Verfahren bei Staatsanwaltschaft oder Gericht geendet hat, nachdem die Behörde ihres vorläufig eingestellt hat. -/
inductive Gerichtsende where
  /-- Es läuft noch. -/
  | laeuft
  /-- Die Staatsanwaltschaft hat nach § 202 Abs 1 eingestellt (Zuständigkeit des Gerichts nicht gegeben). -/
  | einstellung202
  /-- Die Staatsanwaltschaft hat aus anderen Gründen eingestellt oder ist zurückgetreten; das Gericht hat nicht entschieden. -/
  | andereEinstellungStaatsanwaltschaft
  /-- Rechtskräftige Unzuständigkeitsentscheidung: Der Urteilssatz sagt „wegen Unzuständigkeit“ oder nennt § 214. -/
  | unzustaendigkeit
  /-- Rechtskräftiger Freispruch ohne einen solchen Hinweis im Urteilssatz. `erschoepfend`: Eines der beiden Delikte (jenes vor Gericht oder jenes der Behörde) erschöpft den Unrechts- und Schuldgehalt vollständig (VwGH 2002/13/0222). -/
  | freispruch (erschoepfend : Bool)
  /-- Rechtskräftiger Schuldspruch. -/
  | schuldspruch
  deriving DecidableEq, Repr

/-- Was mit dem Verfahren der Finanzstrafbehörde geschieht. -/
inductive Behoerdenverfahren where
  /-- Es bleibt vorläufig eingestellt (Abs 1). -/
  | vorlaeufigEingestellt
  /-- Die Behörde hat es fortzusetzen (Abs 5). -/
  | fortzusetzen
  /-- Es ist endgültig einzustellen (Abs 6). -/
  | endgueltigEinzustellen
  /-- Das Gesetz nennt den Fall nicht. -/
  | offen
  deriving DecidableEq, Repr

/-- § 54 Abs 1, 5 und 6: Folge für das Verfahren der Finanzstrafbehörde. Was für den Freispruch gilt, richtet sich nach dem Urteilssatz (VwGH 2002/13/0222). -/
def folgeFuerBehoerde : Gerichtsende → Behoerdenverfahren
  | .laeuft => .vorlaeufigEingestellt
  | .einstellung202 | .unzustaendigkeit => .fortzusetzen
  | .freispruch true | .schuldspruch => .endgueltigEinzustellen
  | .freispruch false | .andereEinstellungStaatsanwaltschaft => .offen

/-- Ausgewiesen (alle Fälle der Definition): wann die Behörde weitermacht und wann nicht. -/
theorem folge_fuer_behoerde_faelle :
    folgeFuerBehoerde .laeuft = .vorlaeufigEingestellt ∧ folgeFuerBehoerde .einstellung202 = .fortzusetzen ∧ folgeFuerBehoerde .unzustaendigkeit = .fortzusetzen ∧
    folgeFuerBehoerde (.freispruch true) = .endgueltigEinzustellen ∧ folgeFuerBehoerde (.freispruch false) = .offen ∧ folgeFuerBehoerde .schuldspruch = .endgueltigEinzustellen ∧ folgeFuerBehoerde .andereEinstellungStaatsanwaltschaft = .offen := by
  decide

/-- § 54 Abs 5 letzter Halbsatz: Der Wertbetrag, der einer Bestrafung nach Rückkehr vom Gericht höchstens zugrunde gelegt werden darf: nie mehr, als „der finanzstrafbehördlichen Zuständigkeit entspricht“. `wertCent` ist der festgestellte
    Wertbetrag des Finanzvergehens oder die Summe der zusammentreffenden, alle von derselben Art. Für eine Gruppe aus Zoll- und anderen Vergehen (zwei Grenzen nebeneinander, OGH 13 Os 2/18w) rechnet die Funktion nicht. -/
def wertbetragNachRueckkehrCent (g : Grenzen) (a : Art) (wertCent : Nat) : Nat := min wertCent (Zustaendigkeit.gerichtsGrenzeCent g a)

/-- **Satz (§ 54 Abs 5):** Mit dem gedeckelten Betrag wäre das Gericht für ein einzelnes Finanzvergehen nie zuständig. -/
theorem nach_rueckkehr_nie_gericht (g : Grenzen) (v : Zustaendigkeit.Vergehen) :
    Zustaendigkeit.einzelnGericht g { v with wertCent := wertbetragNachRueckkehrCent g v.art v.wertCent } = false := by
  have h : ¬ Zustaendigkeit.gerichtsGrenzeCent g v.art < min v.wertCent (Zustaendigkeit.gerichtsGrenzeCent g v.art) := by omega
  simp [Zustaendigkeit.einzelnGericht, wertbetragNachRueckkehrCent, h]

/-- Zahlen: Stellt die Behörde nach der Unzuständigkeitsentscheidung doch 180 000 Euro fest, darf sie nur 150 000 Euro zugrunde legen (Zoll: 75 000 Euro); 90 000 Euro bleiben 90 000 Euro. -/
theorem wertbetrag_nach_rueckkehr_beispiele :
    wertbetragNachRueckkehrCent Zustaendigkeit.grenzenHeute .sonstige 18000000 = 15000000 ∧ wertbetragNachRueckkehrCent Zustaendigkeit.grenzenHeute .eingangsAusgangsabgaben 18000000 = 7500000 ∧
    wertbetragNachRueckkehrCent Zustaendigkeit.grenzenHeute .sonstige 9000000 = 9000000 := by
  decide

/-! ## Anbringen (§ 56 Abs 2) -/

/-- Wege, auf denen eine Eingabe die Finanzstrafbehörde erreicht. -/
inductive Weg where
  /-- Schriftlich, persönlich oder durch die Post abgegeben. -/
  | schriftlich
  /-- Automationsunterstützt; `zugelassen`: Eine Verordnung des Bundesministers für Finanzen lässt diesen Weg ausdrücklich zu und die Eingabe hält sich daran. -/
  | elektronisch (zugelassen : Bool)
  /-- E-Mail (keine Verordnung lässt sie zu, VwGH Ra 2023/16/0016). -/
  | email
  deriving DecidableEq, Repr

/-- § 56 Abs 2: Gilt die Eingabe als eingebracht? Der zweite Satz steht seit 29. Dezember 2015 im Gesetz; für E-Mails galt schon davor dasselbe (VwGH 2011/16/0143), für andere elektronische Wege ohne Zulassung ist das hier nicht geprüft. -/
def eingebracht (tag : Datum) : Weg → Wertung
  | .schriftlich => .ja
  | .elektronisch true => .ja
  | .elektronisch false => if seit .rueckfall2015 tag then .nein else .offen
  | .email => .nein

/-- Beispiele: Brief, zugelassener und nicht zugelassener elektronischer Weg, E-Mail. -/
theorem eingebracht_beispiele :
    eingebracht ⟨2026, 3, 2⟩ .schriftlich = .ja ∧ eingebracht ⟨2026, 3, 2⟩ (.elektronisch true) = .ja ∧ eingebracht ⟨2026, 3, 2⟩ (.elektronisch false) = .nein ∧ eingebracht ⟨2026, 3, 2⟩ .email = .nein ∧
    eingebracht ⟨2015, 12, 28⟩ (.elektronisch false) = .offen ∧ eingebracht ⟨2015, 12, 29⟩ (.elektronisch false) = .nein := by
  decide +kernel

/-! ## Ton- und Bildaufnahme, Videovernehmung (§§ 56a, 56b) -/

/-- § 56a Abs 1 (seit 15. August 2018): Darf die Vernehmung aufgenommen werden? `none`: davor nicht geregelt. -/
def aufnahmeZulaessig (tag : Datum) (ausdruecklichInformiert zurGaenze : Bool) : Option Bool :=
  if seit .milderung2018 tag then some (ausdruecklichInformiert && zurGaenze) else none

/-- § 56a Abs 3: Ist die Aussage wörtlich wiederzugeben? Wenn es für die Beurteilung erforderlich ist oder die vernommene Person es verlangt. -/
def woertlichWiederzugeben (erforderlich : Wertung) (verlangt : Bool) : Wertung := Wertung.oder erforderlich (Wertung.ofBool verlangt)

/-- Beispiele zur Aufnahme und zur wörtlichen Wiedergabe. -/
theorem finstrg_aufnahme_beispiele :
    aufnahmeZulaessig ⟨2026, 3, 2⟩ true true = some true ∧ aufnahmeZulaessig ⟨2026, 3, 2⟩ false true = some false ∧ aufnahmeZulaessig ⟨2026, 3, 2⟩ true false = some false ∧
    aufnahmeZulaessig ⟨2018, 8, 14⟩ true true = none ∧ aufnahmeZulaessig ⟨2018, 8, 15⟩ true true = some true ∧
    woertlichWiederzugeben .nein true = .ja ∧ woertlichWiederzugeben .nein false = .nein ∧ woertlichWiederzugeben .offen false = .offen ∧ woertlichWiederzugeben .ja false = .ja := by
  decide +kernel

/-- Wo sich die zu vernehmende Person bei der Übertragung befindet. -/
inductive Aufenthalt where
  /-- In der Amtsräumlichkeit, in die sie geladen wurde (§ 56b Abs 1). -/
  | amtsraum
  /-- Außerhalb einer Amtsräumlichkeit, im Inland; `verhindert`: Krankheit, Gebrechlichkeit oder sonst ein begründetes Hindernis; `organAnwesend`: Ein Organ der Finanzstrafbehörde ist dort anwesend (Abs 1a). -/
  | ausserhalb (verhindert : Wertung) (organAnwesend : Bool)
  /-- Im Ausland; `rechtshilfe`: Die zuständige ausländische Behörde leistet Amts- oder Rechtshilfe (Abs 2). -/
  | ausland (rechtshilfe : Bool)
  deriving DecidableEq, Repr

/-- § 56b in der Fassung seit 2021: Ist die Vernehmung über Ton- oder Ton- und Bildübertragung zulässig? `oekonomisch`: „aus verfahrensökonomischen Gründen“ (Abs 1). Abs 2 nennt für das Ausland eine zusätzliche Bedingung („nur zulässig, wenn“), keine Ausnahme davon. In den Fällen des Abs 1a ersetzt das Hindernis
    der Person die verfahrensökonomischen Gründe; das ist eine Lesart, der Wortlaut sagt es nicht. Vor 2021 waren die Voraussetzungen andere; sie sind nicht modelliert (`none`). -/
def videovernehmung (tag : Datum) (oekonomisch : Wertung) (a : Aufenthalt) : Option Wertung :=
  if !seit .organisation2021 tag then none
  else some (match a with
    | .amtsraum => oekonomisch
    | .ausserhalb verhindert organ => Wertung.und verhindert (Wertung.ofBool organ)
    | .ausland hilfe => Wertung.und oekonomisch (Wertung.ofBool hilfe))

/-- § 56b Abs 3: Bis wann kann die in den Fällen des Abs 1a vernommene Person Einwendungen zur Niederschrift erheben? Zwei Wochen ab Zustellung, nach § 108 BAO (§ 56 Abs 2). -/
def einwendungenBis (k : AVG.Fristen.Kalender) (zustellung : Datum) : Datum := Datum.ofTag (BAO.Fristen.fristEnde k (.wochen 2) zustellung)

/-- Beispiele zur Vernehmung über Video: zu Hause nur, wenn die Person verhindert und ein Organ anwesend ist; im Ausland nur mit Rechtshilfe. Zustellung am 2. März 2026: Einwendungen bis 16. März 2026. -/
theorem finstrg_videovernehmung_beispiele :
    videovernehmung ⟨2026, 3, 2⟩ .ja .amtsraum = some .ja ∧ videovernehmung ⟨2026, 3, 2⟩ .ja (.ausserhalb .ja true) = some .ja ∧ videovernehmung ⟨2026, 3, 2⟩ .ja (.ausserhalb .ja false) = some .nein ∧
    videovernehmung ⟨2026, 3, 2⟩ .ja (.ausserhalb .nein true) = some .nein ∧ videovernehmung ⟨2026, 3, 2⟩ .ja (.ausland false) = some .nein ∧ videovernehmung ⟨2026, 3, 2⟩ .ja (.ausland true) = some .ja ∧ videovernehmung ⟨2026, 3, 2⟩ .nein (.ausland true) = some .nein ∧ videovernehmung ⟨2026, 3, 2⟩ .nein (.ausserhalb .ja true) = some .ja ∧
    videovernehmung ⟨2020, 12, 31⟩ .ja .amtsraum = none ∧ videovernehmung ⟨2021, 1, 1⟩ .offen .amtsraum = some .offen ∧ einwendungenBis AVG.Fristen.kalender2026 ⟨2026, 3, 2⟩ = ⟨2026, 3, 16⟩ := by
  decide +kernel

/-! ## Information und Übersetzung (§ 57 Abs 3 bis 4a) -/

/-- § 57 Abs 3 Satz 1 und 2 (seit 2008): Muss der Beschuldigte jetzt über Verfahren, Tatverdacht und wesentliche Rechte informiert werden? Nur „so lange“ nicht, als besondere Umstände befürchten lassen, dass sonst der Zweck der Ermittlungen gefährdet wäre. -/
def informationspflicht (zweckGefaehrdet : Wertung) : Wertung := Wertung.nicht zweckGefaehrdet

/-- § 56 Abs 5 Z 4: Darf die Finanzstrafbehörde von der Verfolgung eines Verbandes absehen? `verzichtbar`: Verfolgung und Sanktionierung erscheinen nach der Abwägung verzichtbar; `geboten`: Sie sind geboten, um Taten anderer Verbände entgegenzuwirken oder wegen eines sonstigen
    besonderen öffentlichen Interesses. -/
def verbandAbsehenErlaubt (verzichtbar geboten : Wertung) : Wertung := Wertung.und verzichtbar (Wertung.nicht geboten)

/-- Beispiele: Informieren muss die Behörde, solange nichts gefährdet ist; vom Verband darf sie nicht absehen, wenn ein öffentliches Interesse entgegensteht. -/
theorem information_und_verband_beispiele :
    informationspflicht .nein = .ja ∧ informationspflicht .ja = .nein ∧ informationspflicht .offen = .offen ∧ verbandAbsehenErlaubt .ja .nein = .ja ∧ verbandAbsehenErlaubt .ja .ja = .nein ∧ verbandAbsehenErlaubt .nein .nein = .nein ∧ verbandAbsehenErlaubt .ja .offen = .offen := by
  decide

/-- Vor wem das Verfahren läuft, für die Übersetzungshilfe des § 57 Abs 4a. -/
inductive Stadium where
  /-- Ein Spruchsenat hat nach § 58 Abs 2 zu verhandeln und zu entscheiden. -/
  | spruchsenat
  /-- Rechtsmittelverfahren. -/
  | rechtsmittel
  /-- Sonst die Finanzstrafbehörde. -/
  | einzelorgan
  deriving DecidableEq, Repr

/-- Welche Übersetzungshilfe in Frage steht. -/
inductive Hilfe where
  /-- Mündlich, für Belehrung, Beweisaufnahmen und Verhandlung (Abs 4). -/
  | muendlich
  /-- Für das Gespräch mit dem Verteidiger (Abs 4a lit a). -/
  | verteidigergespraech
  /-- Schriftlich, für wesentliche Aktenstücke (Abs 4a lit b). -/
  | aktenstuecke
  deriving DecidableEq, Repr

/-- § 57 Abs 4 und 4a (seit 1. August 2013): Ist diese Übersetzungshilfe zu leisten? `erforderlich`: Der Beschuldigte kann sich in der Verfahrenssprache nicht hinreichend verständigen und ein faires Verfahren und seine Verteidigung verlangen sie;
    `eigens`: das weitere Erfordernis bei lit a („im Interesse einer zweckentsprechenden Verteidigung“ und rechtzeitiger Antrag) und lit b („Für die Verteidigung wesentliche Aktenstücke“). Bei Aktenstücken heißt `ja` nicht immer schriftlich: Nach lit b kann ein Auszug, eine mündliche Übersetzung oder, mit Verteidiger, eine mündliche Zusammenfassung genügen. `none` vor diesem Tag. -/
def uebersetzungshilfe (tag : Datum) (s : Stadium) (h : Hilfe) (erforderlich eigens : Wertung) : Option Wertung :=
  if !seit .uebersetzung2013 tag then none
  else some (match h with
    | .muendlich => erforderlich
    | .verteidigergespraech | .aktenstuecke => if s = .einzelorgan then .nein else Wertung.und erforderlich eigens)

/-- § 57 Abs 4a lit a letzter Satz: Ist der Antrag auf einen Dolmetscher für das Verteidigergespräch rechtzeitig? „spätestens eine Woche vor Beginn der Amtshandlung“; sieben Tage davor genügt. Die Woche wird zurückgerechnet; fällt der letzte Tag auf einen freien Tag, verschiebt ihn das Modell nicht: § 108 Abs 3 BAO rückt ein Fristende nur nach hinten,
    das würde die Woche für die Behörde verkürzen. Entschieden ist das nicht. -/
def dolmetscherantragRechtzeitig (antrag amtshandlung : Datum) : Bool := decide (antrag.toTag + 7 ≤ amtshandlung.toTag)

/-- Beispiele zur Übersetzungshilfe: Ohne Spruchsenat gibt es Hilfe nur bei den Amtshandlungen selbst. Amtshandlung am 13. April 2026: letzter Tag für den Antrag ist der Ostermontag, 6. April, nicht der 7. April. -/
theorem uebersetzungshilfe_beispiele :
    uebersetzungshilfe ⟨2026, 3, 2⟩ .einzelorgan .muendlich .ja .nein = some .ja ∧ uebersetzungshilfe ⟨2026, 3, 2⟩ .einzelorgan .aktenstuecke .ja .ja = some .nein ∧ uebersetzungshilfe ⟨2026, 3, 2⟩ .spruchsenat .aktenstuecke .ja .ja = some .ja ∧
    uebersetzungshilfe ⟨2026, 3, 2⟩ .rechtsmittel .verteidigergespraech .ja .ja = some .ja ∧ uebersetzungshilfe ⟨2026, 3, 2⟩ .spruchsenat .verteidigergespraech .ja .nein = some .nein ∧ uebersetzungshilfe ⟨2026, 3, 2⟩ .spruchsenat .aktenstuecke .nein .ja = some .nein ∧
    uebersetzungshilfe ⟨2013, 7, 31⟩ .spruchsenat .muendlich .ja .ja = none ∧ uebersetzungshilfe ⟨2013, 8, 1⟩ .spruchsenat .muendlich .ja .ja = some .ja ∧
    dolmetscherantragRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 9⟩ = true ∧ dolmetscherantragRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 3, 9⟩ = false ∧
    dolmetscherantragRechtzeitig ⟨2026, 4, 6⟩ ⟨2026, 4, 13⟩ = true ∧ dolmetscherantragRechtzeitig ⟨2026, 4, 7⟩ ⟨2026, 4, 13⟩ = false := by
  decide +kernel

/-! ## Säumnis der Behörde (§ 57 Abs 6) -/

/-- Wer mit der Verfahrenshandlung säumig ist. -/
inductive Saeumig where
  | finanzstrafbehoerde
  | spruchsenat
  | vorsitzenderSpruchsenat
  deriving DecidableEq, Repr

/-- An wen der Fristsetzungsantrag gerichtet ist (Einbringung immer bei der säumigen Finanzstrafbehörde). -/
inductive Fristsetzer where
  /-- Bis 2013: Vorsitzender des Berufungssenates des unabhängigen Finanzsenates. -/
  | vorsitzenderBerufungssenat
  /-- Seit 2014: Bundesministerium für Finanzen. -/
  | bundesministerium
  deriving DecidableEq, Repr

/-- § 57 Abs 6: Wer setzt die Frist? `none` vor 2008. -/
def fristsetzer (tag : Datum) : Option Fristsetzer :=
  if !seit .auslieferung2008 tag then none else if seit .bundesfinanzgericht2014 tag then some .bundesministerium else some .vorsitzenderBerufungssenat

/-- § 57 Abs 6: Hat der Fristsetzungsantrag des Beschuldigten Aussicht? `verpflichtetSeit`: Eintritt der Verpflichtung der Behörde; `saeumig`: Die Behörde ist mit der Verfahrenshandlung säumig (Wertung); `nachgeholt`: Sie hat sie bis zur Entscheidung vorgenommen, dann
    „gilt der Antrag als zurückgezogen“. Zwei-Jahres-Frist und Ausschluss des Spruchsenates gelten seit 30. Dezember 2014. Vor dem Tag, an dem die Behörde handeln musste, ist sie nicht säumig. An einem freien letzten Tag ist die Rechtzeitigkeit `offen` zwischen dem rechnerischen und dem verschobenen Ende. -/
def fristsetzungsantrag (tag verpflichtetSeit : Datum) (wer : Saeumig) (saeumig : Wertung) (nachgeholt : Bool) : Option Wertung :=
  if !seit .auslieferung2008 tag then none
  else if nachgeholt || Datum.lt tag verpflichtetSeit then some .nein
  else if !seit .zuschlag2014 tag then some (if wer = .finanzstrafbehoerde then saeumig else .offen)
  else if wer ≠ .finanzstrafbehoerde then some .nein
  else some (Wertung.und saeumig (Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebungBao (plusJahre verpflichtetSeit 2) tag))

/-- Beispiele und Grenztage: Verpflichtung am 2. März 2024 (ein Samstag), Antrag bis 2. März 2026 (Montag); gegen den Spruchsenat nie. -/
theorem finstrg_fristsetzungsantrag_beispiele :
    fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2024, 3, 2⟩ .finanzstrafbehoerde .ja false = some .ja ∧ fristsetzungsantrag ⟨2026, 3, 3⟩ ⟨2024, 3, 2⟩ .finanzstrafbehoerde .ja false = some .nein ∧
    fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2024, 2, 29⟩ .finanzstrafbehoerde .ja false = some .offen ∧ fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩ .finanzstrafbehoerde .nein false = some .nein ∧
    fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩ .finanzstrafbehoerde .ja true = some .nein ∧ fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩ .spruchsenat .ja false = some .nein ∧ fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2025, 3, 3⟩ .vorsitzenderSpruchsenat .ja false = some .nein ∧
    fristsetzungsantrag ⟨2014, 12, 29⟩ ⟨2010, 3, 1⟩ .finanzstrafbehoerde .ja false = some .ja ∧ fristsetzungsantrag ⟨2014, 12, 30⟩ ⟨2010, 3, 1⟩ .finanzstrafbehoerde .ja false = some .nein ∧ fristsetzungsantrag ⟨2014, 12, 29⟩ ⟨2014, 3, 3⟩ .spruchsenat .ja false = some .offen ∧
    fristsetzungsantrag ⟨2007, 12, 31⟩ ⟨2007, 3, 1⟩ .finanzstrafbehoerde .ja false = none ∧
    fristsetzungsantrag ⟨2026, 3, 2⟩ ⟨2026, 3, 3⟩ .finanzstrafbehoerde .ja false = some .nein ∧ fristsetzungsantrag ⟨2026, 3, 3⟩ ⟨2026, 3, 3⟩ .finanzstrafbehoerde .ja false = some .ja ∧
    fristsetzer ⟨2007, 12, 31⟩ = none ∧ fristsetzer ⟨2008, 1, 1⟩ = some .vorsitzenderBerufungssenat ∧ fristsetzer ⟨2013, 12, 31⟩ = some .vorsitzenderBerufungssenat ∧ fristsetzer ⟨2014, 1, 1⟩ = some .bundesministerium := by
  decide +kernel

/-! ## Keine zweite Verfolgung (§ 57 Abs 8) -/

/-- Wege, auf denen ein rechtswirksam beendetes Verfahren trotzdem weitergehen kann. -/
inductive Durchbrechung where
  | keine
  | wiederaufnahme
  | wiedereinsetzung
  /-- § 170: Fortführung nach Aufhebung. -/
  | fortfuehrung170
  deriving DecidableEq, Repr

/-- § 57 Abs 8 (seit 2008): Steht diese Bestimmung einer Verfolgung entgegen? Nach rechtswirksamer Beendigung ja, wenn es derselbe Verdächtige und dieselbe Tat ist und keiner der drei genannten Wege offensteht; ob deren eigene Voraussetzungen erfüllt sind, ist die Eingabe `voraussetzungen`.
    `nein` heißt nur, dass Abs 8 nicht entgegensteht. Ob die Tat sonst verfolgt werden darf (Verjährung, andere Hindernisse), sagt die Funktion nicht. -/
def verfolgungsverbotNach57Abs8 (rechtswirksamBeendet derselbeVerdaechtige dieselbeTat : Bool) (d : Durchbrechung) (voraussetzungen : Wertung) : Wertung :=
  if rechtswirksamBeendet && derselbeVerdaechtige && dieselbeTat then (if d = .keine then .ja else Wertung.nicht voraussetzungen) else .nein

/-- Beispiele zur neuerlichen Verfolgung. -/
theorem neuerliche_verfolgung_beispiele :
    verfolgungsverbotNach57Abs8 true true true .keine .ja = .ja ∧ verfolgungsverbotNach57Abs8 true true true .wiederaufnahme .ja = .nein ∧ verfolgungsverbotNach57Abs8 true true true .wiederaufnahme .nein = .ja ∧ verfolgungsverbotNach57Abs8 true true false .keine .nein = .nein ∧
    verfolgungsverbotNach57Abs8 false true true .keine .nein = .nein ∧ verfolgungsverbotNach57Abs8 true false true .keine .nein = .nein ∧ verfolgungsverbotNach57Abs8 true true true .fortfuehrung170 .offen = .offen := by
  decide

end AustrianLawLean.FinStrG.Verfahrensgrundsaetze
