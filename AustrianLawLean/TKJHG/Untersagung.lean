import AustrianLawLean.TKJHG.Einrichtungen

/-!
# Tiroler Kinder- und Jugendhilfegesetz (TKJHG): Wohnungen, Untersagung, Änderungen und Leistungsverträge (§§ 12, 12a, 22 bis 22c)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 27. Dezember 2026. Gesetzesnummer 20000550. Dokumentnummern: § 12 `LTI40045534`, § 12a
`LTI40045556`, § 22 `LTI40045540`, § 22a `LTI40045557`, § 22b `LTI40045558`, § 22c `LTI40045559` (alle ab 1. 2. 2021). Quelle:
Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Wortlaut

§ 12a Abs 3: „Die Landesregierung hat den vorläufigen Betrieb der privaten Kinder- und Jugendhilfeeinrichtung mit schriftlichem
Bescheid zu untersagen, wenn das Wohl der Minderjährigen erheblich und unmittelbar gefährdet wird.“

§ 12a Abs 4: „Die Kenntnisnahme der vorläufigen Inbetriebnahme erlischt mit der Untersagung des vorläufigen Betriebes nach
Abs. 3, mit der Erteilung einer Bewilligung nach § 12 Abs. 1 oder mit der Versagung der Bewilligung nach § 12 Abs. 4.“

§ 22a Abs 2 Satz 1: „Der Bewilligungsinhaber hat jede beabsichtigte Inbetriebnahme oder Auflassung einer Wohnung spätestens
vier Wochen vor der geplanten Inbetriebnahme oder Auflassung schriftlich der Landesregierung anzuzeigen.“

§ 22b Abs 2 Satz 1: „Der Träger der Einrichtung hat jede beabsichtigte Inbetriebnahme oder Auflassung einer Wohnung spätestens
vier Wochen vor der geplanten Inbetriebnahme schriftlich der Landesregierung anzuzeigen.“

§ 22a Abs 3 und § 22b Abs 3: „Liegen die Voraussetzungen für eine fachgerechte Betreuung von Minderjährigen und jungen
Erwachsenen nicht vor, so hat die Landesregierung die Durchführung der angezeigten Inbetriebnahme mit schriftlichem Bescheid zu
untersagen.“

§ 22 Abs 6 Satz 3: „Die Landesregierung kann auf Antrag mit Bescheid eine Nachsicht von einzelnen Anforderungen erteilen, wenn
deren Erfüllung dem Träger der Einrichtung wirtschaftlich nicht zumutbar ist und das Wohl der Minderjährigen dadurch nicht
gefährdet wird.“

## Rechtsprechung

* Abfragen `TKJHG §12` und `TKJHG §22` (Vwgh, Lvwg): 0 Treffer in den Rechtssätzen (27. 12. 2026). Die Funktionen folgen dem
  Wortlaut.

## Lesarten

* **Auflassung beim Innen- und Außenwohnen.** § 22b Abs 2 verlangt die Anzeige auch der Auflassung, nennt eine Frist aber nur für
  die Inbetriebnahme (§ 22a Abs 2 nennt beide). Bis zum geplanten Tag gibt `anzeigeWohnung` für die Auflassung deshalb `offen`;
  eine Anzeige nach dem geplanten Tag zeigt keine beabsichtigte Auflassung mehr an (`nein`).
* **Zwei Jahre beim vorläufigen Betrieb.** § 12a Abs 5 und § 22c Abs 5 erklären § 22 Abs 12 (Erlöschen der Bewilligung nach
  zwei Jahren Nichtbetrieb) für sinngemäß anwendbar; das Modell liest darunter das Erlöschen der Kenntnisnahme. Die Aufzählung
  in Abs 4 nennt diesen Grund nicht.
* **Behebungsaufträge beim vorläufigen Betrieb.** § 12a Abs 5 und § 22c Abs 5 nennen § 22 Abs 7, 8 und 12 (bei § 22c auch 13),
  nicht Abs 9 (behebbare Mängel). Untersagt wird der vorläufige Betrieb daher im Modell nur nach Abs 3, bei erheblicher und
  unmittelbarer Gefährdung.
* **Vier Wochen rückwärts** wie in `AustrianLawLean.TKJHG.Einrichtungen`.

## Befunde

* § 22a Abs 1 nennt für die Bewilligung weder Personal noch Räume als Voraussetzung, § 22b Abs 1 auch nicht die
  wirtschaftlichen Voraussetzungen. Anforderungen der Verordnung nach § 22 Abs 6 und der Entzug nach § 22 Abs 10 gelten
  trotzdem sinngemäß (§ 22a Abs 5, § 22b Abs 5).
* § 22b Abs 2 nennt für die Anzeige einer Auflassung keine Frist, § 22a Abs 2 für denselben Vorgang vier Wochen.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 22b Abs 2 verlangt die Anzeige auch der Auflassung, nennt die vier Wochen aber nur „vor der geplanten Inbetriebnahme“
  (anders § 22a Abs 2).

## Geltungsbeginn

Die Paragraphen gelten in dieser Fassung seit 1. 2. 2021 (RIS); §§ 22a, 22b, 22c und 12a gab es zum 1. 1. 2020 nicht. Für Tage
davor geben die Funktionen `offen` oder `none`. § 50 Abs 1: Frühere Bewilligungen nach dem Tiroler Jugendwohlfahrtsgesetz 2002
bleiben aufrecht.

## Nicht modelliert

* § 12 Abs 2 (räumliche Beschränkung, Anhörung des Beirats), Abs 3 (Befristung, Auflagen), Abs 9 (Förderung), Abs 10 und 11 sowie
  § 22 Abs 14 (COVID-19-Regeln).
* § 12 Abs 8 Satz 1 (Vertragspflicht und Inhalt bei privaten Einrichtungen) und § 22 Abs 13 Satz 2 und 4 (Inhalt, Vorrang
  gemeinnütziger Träger).
* § 22 Abs 2, 4, 5 und 11 (Auflagen, Rechtsnachfolge, Eltern-Kind-Einrichtungen, Schutz bei Gefahr im Verzug); die Aufsicht
  nach § 22 Abs 7 und 8.
-/

-- Modultabelle: §§ 12, 12a, 22, 22a, 22b, 22c TKJHG | `kenntnisnahme_erlischt_nie_ohne_grund`, `innenAussen_auflassung_vier_wochen_genuegen`

namespace AustrianLawLean.TKJHG.Untersagung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erstes Datum der Fassung. -/
def inkraft : Datum := ⟨2021, 2, 1⟩

/-- § 22a Abs 1: Ist die Bewilligung für betreutes Wohnen zu erteilen? Verlangt sind nur das Konzept samt Personalkonzept (lit a)
und die wirtschaftlichen Voraussetzungen (lit b). -/
def bewilligungBetreutesWohnen (stichtag : Datum) (a : Einrichtungen.Antrag) : Wertung :=
  if Datum.lt stichtag inkraft then .offen else Wertung.und a.konzept a.wirtschaft

/-- Ergebnis zur Bewilligung nach § 22b Abs 1. -/
inductive InnenAussen where
  /-- Die Betreuungsform ist schon von der Bewilligung nach § 22 Abs 1 umfasst. -/
  | bereitsUmfasst
  /-- Eine eigene Bewilligung ist zu erteilen oder nicht (Wertung der Voraussetzungen). -/
  | bewilligung (erteilen : Wertung)
  /-- Der Antragsteller ist nicht Träger einer nach § 22 Abs 1 bewilligten Einrichtung. -/
  | nichtAntragsberechtigt
  deriving DecidableEq, Repr

/-- § 22b Abs 1: Bewilligung des Innen- und Außenwohnens. Antragsberechtigt ist der Träger einer nach § 22 Abs 1 bewilligten
Einrichtung; verlangt sind sozialpädagogisches Konzept und Personalkonzept. -/
def bewilligungInnenAussen (stichtag : Datum) (vonBewilligungUmfasst traegerBewilligt : Bool) (konzept personalkonzept : Wertung) :
    Option InnenAussen :=
  if Datum.lt stichtag inkraft then none
  else some (if vonBewilligungUmfasst then .bereitsUmfasst
    else if !traegerBewilligt then .nichtAntragsberechtigt
    else .bewilligung (Wertung.und konzept personalkonzept))

/-- Welche Wohnform angezeigt wird. -/
inductive Wohnform where
  | betreutesWohnen
  | innenAussenWohnen
  deriving DecidableEq, Repr

/-- Was angezeigt wird. -/
inductive Vorgang where
  | inbetriebnahme
  | auflassung
  deriving DecidableEq, Repr

/-- § 22a Abs 2 und § 22b Abs 2: Ist die Anzeige am Tag `anzeige` rechtzeitig für den am Tag `geplant` beabsichtigten Vorgang?
Bei der Auflassung im Innen- und Außenwohnen nennt der Text keine Frist: Wer vier Wochen vorher anzeigt, ist in jeder Lesart
rechtzeitig, wer nach dem geplanten Tag anzeigt, ist zu spät, dazwischen `offen`. -/
def anzeigeWohnung (form : Wohnform) (vorgang : Vorgang) (geplant anzeige : Datum) : Wertung :=
  if Datum.lt geplant inkraft then .offen
  else match form, vorgang with
    | .innenAussenWohnen, .auflassung =>
      if Einrichtungen.anzeigeRechtzeitig geplant anzeige = .ja then .ja
      else if Datum.lt geplant anzeige then .nein else .offen
    | _, _ => Einrichtungen.anzeigeRechtzeitig geplant anzeige

/-- § 22a Abs 3 und § 22b Abs 3: Muss die Landesregierung die angezeigte Inbetriebnahme untersagen? -/
def wohnungUntersagen (stichtag : Datum) (fachgerechteBetreuungMoeglich : Wertung) : Wertung :=
  if Datum.lt stichtag inkraft then .offen else Wertung.nicht fachgerechteBetreuungMoeglich

/-- § 12a Abs 3 und § 22c Abs 3: Muss der vorläufige Betrieb untersagt werden? -/
def vorlaeufigUntersagen (stichtag : Datum) (wohlErheblichUndUnmittelbarGefaehrdet : Wertung) : Wertung :=
  if Datum.lt stichtag inkraft then .offen else wohlErheblichUndUnmittelbarGefaehrdet

/-- Was seit der Kenntnisnahme geschehen ist. -/
structure Verlauf where
  /-- § 12a Abs 3 bzw. § 22c Abs 3: Der vorläufige Betrieb wurde untersagt. -/
  untersagt : Bool
  /-- Die Bewilligung wurde erteilt. -/
  bewilligt : Bool
  /-- Die Bewilligung wurde versagt. -/
  versagt : Bool
  /-- Letzter Tag, an dem die Einrichtung betrieben wurde. -/
  letzterBetrieb : Datum

/-- § 12a Abs 4 und 5, § 22c Abs 4 und 5: Ist die Kenntnisnahme der vorläufigen Inbetriebnahme am Tag `stichtag` erloschen?
`none` vor dem 1. 2. 2021. -/
def kenntnisnahmeErloschen (stichtag : Datum) (v : Verlauf) : Option Bool :=
  if Datum.lt stichtag inkraft then none
  else some (v.untersagt || v.bewilligt || v.versagt || Datum.lt (Datum.plusJahre v.letzterBetrieb 2) stichtag)

/-- Folge einer Änderung der Bewilligungsvoraussetzungen. -/
inductive Aenderungsfolge where
  /-- Unverzüglich schriftlich anzeigen. -/
  | anzeige
  /-- Anzeigen; die wesentliche Änderung bedarf zusätzlich einer Bewilligung. -/
  | anzeigeUndBewilligung
  /-- Ob die Änderung wesentlich ist, ist offen (anzuzeigen ist sie in jedem Fall). -/
  | anzeigeBewilligungOffen
  deriving DecidableEq, Repr

/-- § 12 Abs 5, § 22 Abs 3, § 22a Abs 4 und § 22b Abs 4: Änderung der Bewilligungsvoraussetzungen. -/
def aenderungsfolge (stichtag : Datum) (wesentlich : Wertung) : Option Aenderungsfolge :=
  if Datum.lt stichtag inkraft then none
  else some (match wesentlich with
    | .ja => .anzeigeUndBewilligung
    | .nein => .anzeige
    | .offen => .anzeigeBewilligungOffen)

/-- § 22 Abs 6 Satz 3 (nach § 22a Abs 5 und § 22b Abs 5 auch für die Wohnformen): Ist eine Nachsicht von einer Anforderung der
Verordnung möglich? Sie ist eine Befugnis („kann“), nie eine Zusage. -/
def nachsicht (stichtag : Datum) (antrag : Bool) (nichtZumutbar wohlNichtGefaehrdet : Wertung) : Einrichtungen.Vorlaeufig :=
  if Datum.lt stichtag inkraft then .offen
  else Einrichtungen.ausVoraussetzungen (Wertung.und (Wertung.ofBool antrag) (Wertung.und nichtZumutbar wohlNichtGefaehrdet))

/-- § 22 Abs 13 Satz 1: Muss der Kinder- und Jugendhilfeträger vor der Inanspruchnahme einer sozialpädagogischen Einrichtung
einen Leistungsvertrag schließen? Nicht, wenn das Land Tirol selbst Träger ist. -/
def leistungsvertragNoetig (stichtag : Datum) (inanspruchnahmeBeabsichtigt traegerLandTirol : Bool) : Wertung :=
  if Datum.lt stichtag inkraft then .offen else Wertung.ofBool (inanspruchnahmeBeabsichtigt && !traegerLandTirol)

/-- § 12 Abs 8 Satz 2 und § 22 Abs 13 Satz 3: Darf mit dem Träger ein Leistungsvertrag geschlossen werden? Nur, wenn er sich
zur Prüfung seiner Gebarung durch den Landesrechnungshof für diese Leistungen verpflichtet; die Zusage allein genügt nicht
(`offen`). -/
def leistungsvertragZulaessig (stichtag : Datum) (rechnungshofPruefungZugesagt : Bool) : Wertung :=
  if Datum.lt stichtag inkraft then .offen else if rechnungshofPruefungZugesagt then .offen else .nein

/-! ## Sätze und Beispiele -/

/-- Ausgewiesen (entfaltet die Definition): Beim betreuten Wohnen hängt die Bewilligung weder an Personal noch an Räumen noch an der Betreuungsart. -/
theorem betreutesWohnen_ohne_personal_und_raeume (stichtag : Datum) (a : Einrichtungen.Antrag) (p r : Wertung) (s : Bool) :
    bewilligungBetreutesWohnen stichtag { a with personal := p, raeume := r, stationaer := s } =
      bewilligungBetreutesWohnen stichtag a := rfl

/-- Fehlt Personal und sind die Räume ungeeignet, ist eine sozialpädagogische Einrichtung nach § 22 nicht zu bewilligen,
betreutes Wohnen nach § 22a bei vorhandenem Konzept und Wirtschaft aber schon. -/
example :
    Einrichtungen.bewilligungSozialpaedagogisch ⟨2026, 1, 1⟩ ⟨.ja, .nein, .nein, .ja, true⟩ = .nein ∧
    bewilligungBetreutesWohnen ⟨2026, 1, 1⟩ ⟨.ja, .nein, .nein, .ja, true⟩ = .ja ∧
    bewilligungBetreutesWohnen ⟨2026, 1, 1⟩ ⟨.ja, .ja, .ja, .nein, true⟩ = .nein ∧
    bewilligungBetreutesWohnen ⟨2021, 1, 31⟩ ⟨.ja, .ja, .ja, .ja, true⟩ = .offen := by decide +kernel

/-- Wer die Auflassung im Innen- und Außenwohnen so früh anzeigt, wie es § 22a Abs 2 für das betreute Wohnen verlangt, ist
rechtzeitig, obwohl § 22b Abs 2 keine Frist nennt. -/
theorem innenAussen_auflassung_vier_wochen_genuegen (geplant anzeige : Datum) (h : Datum.lt geplant inkraft = false)
    (hv : Einrichtungen.anzeigeRechtzeitig geplant anzeige = .ja) :
    anzeigeWohnung .innenAussenWohnen .auflassung geplant anzeige = .ja := by
  simp [anzeigeWohnung, h, hv]

example : anzeigeWohnung .innenAussenWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 2⟩ = .ja :=
  innenAussen_auflassung_vier_wochen_genuegen _ _ (by decide) (by decide +kernel)

example :
    bewilligungInnenAussen ⟨2026, 1, 1⟩ true true .nein .nein = some .bereitsUmfasst ∧
    bewilligungInnenAussen ⟨2026, 1, 1⟩ false false .ja .ja = some .nichtAntragsberechtigt ∧
    bewilligungInnenAussen ⟨2026, 1, 1⟩ false true .ja .nein = some (.bewilligung .nein) ∧
    bewilligungInnenAussen ⟨2026, 1, 1⟩ false true .offen .ja = some (.bewilligung .offen) ∧
    bewilligungInnenAussen ⟨2021, 1, 31⟩ false true .ja .ja = none := by decide +kernel

/-- Grenztage: geplant am Montag, 30. 3. 2026. Vier Wochen davor ist der 2. 3.; die Auflassung im Innen- und Außenwohnen hat
keine Frist. -/
example :
    anzeigeWohnung .betreutesWohnen .inbetriebnahme ⟨2026, 3, 30⟩ ⟨2026, 3, 2⟩ = .ja ∧
    anzeigeWohnung .betreutesWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 2⟩ = .ja ∧
    anzeigeWohnung .betreutesWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 3⟩ = .nein ∧
    anzeigeWohnung .innenAussenWohnen .inbetriebnahme ⟨2026, 3, 30⟩ ⟨2026, 3, 3⟩ = .nein ∧
    anzeigeWohnung .innenAussenWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 3⟩ = .offen ∧
    anzeigeWohnung .innenAussenWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 30⟩ = .offen ∧
    anzeigeWohnung .innenAussenWohnen .auflassung ⟨2026, 3, 30⟩ ⟨2026, 3, 31⟩ = .nein ∧
    anzeigeWohnung .innenAussenWohnen .auflassung ⟨2021, 1, 31⟩ ⟨2021, 1, 1⟩ = .offen := by decide +kernel

/-- Ohne Untersagung, Bewilligung oder Versagung und bei Betrieb innerhalb der letzten zwei Jahre besteht die Kenntnisnahme. -/
theorem kenntnisnahme_erlischt_nie_ohne_grund (stichtag : Datum) (h : Datum.lt stichtag inkraft = false) (d : Datum)
    (hd : Datum.lt (Datum.plusJahre d 2) stichtag = false) :
    kenntnisnahmeErloschen stichtag ⟨false, false, false, d⟩ = some false := by
  simp [kenntnisnahmeErloschen, h, hd]

example :
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨false, false, false, ⟨2025, 6, 1⟩⟩ = some false ∧
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨true, false, false, ⟨2025, 6, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨false, true, false, ⟨2025, 6, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2026, 1, 1⟩ ⟨false, false, true, ⟨2025, 6, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2025, 3, 1⟩ ⟨false, false, false, ⟨2023, 3, 1⟩⟩ = some false ∧
    kenntnisnahmeErloschen ⟨2025, 3, 2⟩ ⟨false, false, false, ⟨2023, 3, 1⟩⟩ = some true ∧
    kenntnisnahmeErloschen ⟨2021, 1, 31⟩ ⟨true, false, false, ⟨2020, 1, 1⟩⟩ = none := by decide +kernel

example :
    wohnungUntersagen ⟨2026, 1, 1⟩ .nein = .ja ∧ wohnungUntersagen ⟨2026, 1, 1⟩ .ja = .nein ∧
    wohnungUntersagen ⟨2026, 1, 1⟩ .offen = .offen ∧ wohnungUntersagen ⟨2021, 1, 31⟩ .nein = .offen ∧
    vorlaeufigUntersagen ⟨2026, 1, 1⟩ .ja = .ja ∧ vorlaeufigUntersagen ⟨2026, 1, 1⟩ .nein = .nein ∧
    vorlaeufigUntersagen ⟨2021, 1, 31⟩ .ja = .offen ∧
    aenderungsfolge ⟨2026, 1, 1⟩ .ja = some .anzeigeUndBewilligung ∧ aenderungsfolge ⟨2026, 1, 1⟩ .nein = some .anzeige ∧
    aenderungsfolge ⟨2026, 1, 1⟩ .offen = some .anzeigeBewilligungOffen ∧ aenderungsfolge ⟨2021, 1, 31⟩ .ja = none ∧
    nachsicht ⟨2026, 1, 1⟩ true .ja .ja = .imEinzelfallMoeglich ∧ nachsicht ⟨2026, 1, 1⟩ false .ja .ja = .ausgeschlossen ∧
    nachsicht ⟨2026, 1, 1⟩ true .ja .nein = .ausgeschlossen ∧ nachsicht ⟨2026, 1, 1⟩ true .offen .ja = .offen ∧
    nachsicht ⟨2021, 1, 31⟩ true .ja .ja = .offen ∧
    leistungsvertragNoetig ⟨2026, 1, 1⟩ true false = .ja ∧ leistungsvertragNoetig ⟨2026, 1, 1⟩ true true = .nein ∧
    leistungsvertragNoetig ⟨2026, 1, 1⟩ false false = .nein ∧ leistungsvertragNoetig ⟨2021, 1, 31⟩ true false = .offen ∧
    leistungsvertragZulaessig ⟨2026, 1, 1⟩ false = .nein ∧ leistungsvertragZulaessig ⟨2026, 1, 1⟩ true = .offen ∧
    leistungsvertragZulaessig ⟨2021, 1, 31⟩ true = .offen := by decide +kernel

end AustrianLawLean.TKJHG.Untersagung
