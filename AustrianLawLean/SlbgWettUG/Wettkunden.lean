import AustrianLawLean.SlbgWettUG.Wettunternehmer
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburg: Wettunternehmergesetz, Schutz der Wettkunden (§§ 15, 16 Abs 4, 18 Abs 1, 20 Abs 4 und 5, 21, 24c Abs 1 und 2, 24l, 40 Abs 2)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Gesetzesnummer 20001086, geltende Fassung am 29. Dezember 2026.
Dokumentnummern: § 15 LSB40019374 (ab 1. Juni 2017), § 16 LSB40027227 (ab 1. Mai 2023), § 18 LSB40019377 (ab 1. Juni 2017),
§ 20 LSB40027228 (ab 1. Mai 2023), § 21 LSB40027229 (ab 1. Mai 2023), § 24c LSB40027231 (ab 1. Mai 2023), § 24l LSB40022709
(ab 2. August 2019), § 40 LSB40027239.

Zitate (wörtlich, gekürzt mit …):
* **§ 15** (LSB40019374): „Wettunternehmer dürfen die folgenden Wetten nicht anbieten, abschließen oder vermitteln:“
* **§ 15 Z 1** (LSB40019374): „Wetten mit einem Wetteinsatz von mehr als 500 Euro pro Wettabschluss;“
* **§ 15 Z 6** (LSB40019374): „Wetten auf Fußballspiele aus unteren als der jeweils dritthöchsten nationalen Liga;“
* **§ 15 Z 9** (LSB40019374): „Wetten über den Eintritt eines bestimmten Umstandes im Zusammenhang mit einem zum Zeitpunkt des
  Wettabschlusses bereits laufenden Ereignisses („Live-Wetten“, Ereigniswetten oder Negativwetten), ausgenommen:“
* **§ 16 Abs 4** (LSB40027227): „Die im Wettbuch gespeicherten personenbezogenen Daten dürfen frühestens nach Ablauf von fünf
  Jahren, gerechnet ab dem Zeitpunkt des Abschlusses des Wettvorgangs oder der Beendigung der Geschäftsbeziehung, gelöscht
  werden.“
* **§ 18 Abs 1** (LSB40019377): „längstens jedoch für 4 Wochen, weiter betrieben werden, wenn die Überwachung der Einhaltung der
  Ausübungsvorschriften und der Bestimmungen des Wettreglements in der betreffenden Wettannahmestelle durch einen Gehilfen der
  ursprünglichen verantwortlichen Person sichergestellt ist.“
* **§ 20 Abs 4** (LSB40027228): „darf vom Wettunternehmer nur personenbezogen und nur an volljährige Personen ausgegeben werden.“
* **§ 21 Abs 1** (LSB40027229): „haben eine Person von der Teilnahme an einer Wette im Einzelfall oder allgemein auszuschließen,
  wenn für diese Anhaltspunkte im Sinn des Abs 3 bestehen.“
* **§ 21 Abs 2** (LSB40027229): „Die Selbstsperre oder deren Aufhebung erfolgt durch schriftliche Mitteilung an den
  Wettunternehmer.“
* **§ 21 Abs 8** (LSB40027229): „Die Zustimmung der Landesregierung gilt als erteilt, wenn diese nicht innerhalb einer Frist von
  zwei Monaten, gerechnet ab dem Zeitpunkt des Einlangens der Mitteilung, dem Wettunternehmer die Aufhebung der Sperre
  untersagt.“
* **§ 24c Abs 1 Z 2** (LSB40027231): „vor der Annahme von einer oder mehreren Wetten, zwischen denen eine Verbindung zu bestehen
  scheint und der Wetteinsatz aus dieser oder diesen Wetten insgesamt mindestens 2.000 Euro beträgt;“
* **§ 24c Abs 2** (LSB40027231): „bereits dann anzuwenden, wenn der Wetteinsatz, Wettgewinn oder der Auszahlungsbetrag insgesamt
  mindestens 1.000 Euro beträgt.“
* **§ 24l** (LSB40022709): „für die Dauer von fünf Jahren nach Beendigung der Geschäftsbeziehung mit dem Kunden oder nach dem
  Zeitpunkt einer gelegentlichen Transaktion;“
* **§ 40 Abs 2** (LSB40027239): „Vor dem 1. Mai 2023 ausgestellte Wettkundenkarten, die nicht den Anforderungen des § 20 Abs 5
  entsprechen, dürfen bis zum Ablauf des 1. Juli 2023 weiterverwendet werden.“

## Lesarten

* **§ 16 Abs 4, „oder“.** Der Text nennt zwei Anfänge der fünf Jahre: den Abschluss des Wettvorgangs oder das Ende der
  Geschäftsbeziehung. Besteht eine Geschäftsbeziehung, ist zwischen dem Ablauf nach dem ersten und nach dem zweiten Anfang
  `offen`.
* **§ 16 Abs 4 und § 24l, Jahrestag.** Am fünften Jahrestag bleibt es `offen`.
* **§ 18 Abs 1 und § 21 Abs 8, Ende der Frist.** Fällt der letzte Tag auf einen Samstag, Sonntag oder Feiertag, lässt das
  Modell offen, ob § 33 Abs 2 AVG ihn verschiebt: bis zum rechnerischen Tag die eine, ab dem Tag nach dem nächsten Werktag die
  andere Antwort, dazwischen `offen`.
* **§ 40 Abs 2, 1. Juli 2023.** Der Tag war ein Samstag. Das Modell verschiebt den festen Endtermin nicht, weil keine Handlung
  an ihm hängt.
* **§ 20 Abs 5 bei neuen Karten.** Für Karten ab dem 1. Mai 2023, denen ein Element fehlt, sagt der Text nicht, ob sie
  verwendet werden dürfen: `offen`.

## Geltungsbeginn

§ 21 Abs 4 und 8 lauten schon in der Fassung ab 1. Juni 2017 (LSB40019380) gleich; die Funktionen bleiben trotzdem vor dem
1. Mai 2023 `offen`, weil `sperreAufhebbar` dort beginnt.

§ 15, § 16 Abs 4 (seit 23. November 2018), § 18 Abs 1: die Funktionen mit `stichtag` geben vor den jeweils genannten Tagen
`offen` oder `none` aus. § 20 Abs 4 und 5, § 21 und § 24c Abs 1 sind erst ab 1. Mai 2023 geprüft, § 24l ab 2. August 2019.

## Befunde

* **Mehr als 500 Euro Einsatz je Wettabschluss sind verboten, 500 Euro noch nicht** (§ 15 Z 1).
* **Die Zustimmung der Landesregierung zur Aufhebung einer Fremdsperre gilt nach zwei Monaten Schweigen als erteilt**
  (§ 21 Abs 8); die Mindestdauer von sechs Monaten (§ 21 Abs 4) bleibt davon unberührt.
* **Für die Selbstsperre nennt das Gesetz keine Mindestdauer**, sie wird durch schriftliche Mitteilung aufgehoben; eine
  Mindestdauer steht nur bei der Fremdsperre (§ 21 Abs 2 und 4, Fassung seit 1. Mai 2023).

## Rechtsprechung

* VwGH 27. November 2025, Ra 2024/02/0240 (ECLI:AT:VWGH:2025:RA2024020240.L00, Beschluss, Rz 13 und 14): § 15 Z 7 gilt nach dem
  Wortlaut (‚Sportveranstaltungen‘) auch für Fußballspiele, obwohl die Materialien nur andere Sportarten nennen; ein Spiel der
  dritten Liga mit überwiegend Amateuren ist also verboten (`slbg_amateur_fussball`). Die Liga in § 15 Z 6 ist die der
  Erwachsenen; eine Nachwuchsliga ist kein eigener Ligastrang. Verfassungsrechtliche Bedenken gegen Z 6 griff der VwGH nicht auf.
* VwGH 8. Oktober 2025, Ra 2024/02/0017 (ECLI:AT:VWGH:2025:RA2024020017.L00): Die Bestellung einer verantwortlichen Person (§ 18)
  wechselt die verwaltungsstrafrechtliche Verantwortlichkeit nicht; die Vierwochenregel des § 18 Abs 1 betrifft das nicht.
* Zu § 16 Abs 4, § 20 Abs 4 und 5, §§ 21, 24c und 24l ist keine Entscheidung gefunden (RIS, VwGH und LVwG, Norm
  ‚WettunternehmerG Slbg‘, Abfragen vom 30. Dezember 2026; Rechtssätze nicht abgerufen).

## Nicht modelliert

* § 16 Abs 1 bis 3 und 5 (Wettannahmestelle, Wettbuch, Wettschein), § 17 (Kennzeichnung), § 19 (siehe `Wettunternehmer.lean`).
* § 20 Abs 1 bis 3 (Wettterminals).
* § 15 Z 6 für Fußballspiele ohne Ligastufe (Pokal-, Länder- und internationale Spiele): ob etwa ein Pokalspiel unterklassiger
  Vereine erfasst ist, sagt das Modell nicht; mit `fussballLiga := none` greift nur Z 6 nicht.
* § 21 Abs 5 bis 7 (Dokumentation, Schulungen, Einziehung der Karten und Auszahlung des Guthabens).
* § 24c Abs 3 bis 6 (bestehende Kundschaft, Vertreter, Rechtsträger, Trusts); § 24d bis § 24k; die Verordnung (EU) 2015/847 als
  Frage, ob sie anwendbar ist, ist Eingabe.
* @nicht-modelliert 20001086/p16/abs1: Ort des Wettabschlusses.
* @nicht-modelliert 20001086/p16/abs2: Bindung an das Wettreglement und dessen Aushang.
* @nicht-modelliert 20001086/p16/abs3: Führung des Wettbuchs.
* @nicht-modelliert 20001086/p16/abs5: Wettschein.
* @nicht-modelliert 20001086/p16/abs6: entfallen.
* @nicht-modelliert 20001086/p21/abs1/satz1: Befugnis zum Ausschluss ohne Angabe von Gründen.
* @nicht-modelliert 20001086/p21/abs2/satz1: Recht auf Selbstsperre; die Sperre ist in `ausschlussPflicht` Eingabe.
* @nicht-modelliert 20001086/p21/abs2/satz3: Funktion auf der Homepage.
* @nicht-modelliert 20001086/p21/abs3/satz1: Voraussetzungen der Fremdsperre; ob sie verhängt ist, ist Eingabe.
* @nicht-modelliert 20001086/p21/abs5: Dokumentation im Wettbuch.
* @nicht-modelliert 20001086/p21/abs6: Schulungen und Meldewege im Unternehmen.
* @nicht-modelliert 20001086/p21/abs7: Einziehung der Karten und Auszahlung des Guthabens.
* @nicht-modelliert 20001086/p21/abs8/satz3: Parteistellung.
* @nicht-modelliert 20001086/p24c/abs3: bestehende Kundschaft.
* @nicht-modelliert 20001086/p24c/abs4: vertretungsbefugte Personen.
* @nicht-modelliert 20001086/p24c/abs5: Rechtsträger und Trusts.
* @nicht-modelliert 20001086/p24c/abs6: Begünstigte von Trusts.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 16 Abs 4, 18 Abs 1, 20 Abs 4, 21, 24c, 24l, 40 Abs 2 S.WuG | `slbg_einsatz_grenze`, `slbg_zustimmung_fiktion`

namespace AustrianLawLean.SlbgWettUG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)

/-! ## § 15: verbotene Wetten -/

/-- Die Ausnahmen vom Verbot der Live-Wetten (§ 15 Z 9) und der Rest. -/
inductive LiveArt where
  /-- numerisches Zwischenergebnis (oder daraus abgeleitet) eines in den Sportregeln festgelegten Abschnitts -/
  | zwischenergebnisAbschnitt
  /-- numerisches Endergebnis (oder daraus abgeleitet) -/
  | endergebnis
  /-- nächstes Tor in einem Fußballspiel -/
  | naechstesTor
  | sonstige
  deriving DecidableEq, Repr

/-- Die Merkmale einer Wette, an die § 15 ein Verbot knüpft. -/
structure Wette where
  einsatzCent : Nat
  /-- Z 2 bis 4: etwa auf Tötung oder Verletzung abzielend oder die Menschenwürde nach allgemeinem sittlichen Empfinden
      **gröblich** verletzend; maßgeblich ist der Wortlaut der Ziffern -/
  anstoessig : Wertung
  nurTiere : Wertung
  /-- Ligastufe eines Fußballspiels (1 = höchste nationale Liga der Erwachsenen; eine Nachwuchsliga darunter zählt nicht als
      eigener Strang, VwGH Ra 2024/02/0240), `none` bei Ereignissen ohne Ligastufe (siehe „Nicht modelliert“) -/
  fussballLiga : Option Nat
  /-- Z 7 und 8: überwiegend Amateure oder Kinder und Jugendliche -/
  amateureOderJugend : Wertung
  /-- Z 9: `some`, wenn das Ereignis beim Wettabschluss schon läuft -/
  live : Option LiveArt
  /-- Z 10 und 11: schon geschehen, aufgezeichnet oder virtuell -/
  vorbeiOderVirtuell : Wertung
  /-- Z 12 -/
  kundeMinderjaehrig : Wertung

/-- § 15: Ist die Wette verboten? `nein` heißt nur, dass § 15 sie nicht verbietet. -/
def verboteneWette (w : Wette) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2017, 6, 1⟩ then .offen
  else
    [ Wertung.ofBool (decide (50000 < w.einsatzCent)),
      w.anstoessig,
      w.nurTiere,
      Wertung.ofBool ((w.fussballLiga.map (fun l => decide (3 < l))).getD false),
      w.amateureOderJugend,
      Wertung.ofBool (w.live = some .sonstige),
      w.vorbeiOderVirtuell,
      w.kundeMinderjaehrig ].foldr Wertung.oder .nein

/-- Eine erlaubte Wette: 100 Euro auf das Endergebnis eines Spiels der zweiten Liga. -/
def musterWette : Wette :=
  { einsatzCent := 10000, anstoessig := .nein, nurTiere := .nein, fussballLiga := some 2, amateureOderJugend := .nein,
    live := some .endergebnis, vorbeiOderVirtuell := .nein, kundeMinderjaehrig := .nein }

example : verboteneWette musterWette ⟨2026, 12, 30⟩ = .nein := by decide

/-- 500 Euro Einsatz sind noch nicht verboten, ein Cent mehr ist es; die dritte Liga ist erlaubt, die vierte nicht. -/
theorem slbg_einsatz_grenze :
    verboteneWette { musterWette with einsatzCent := 50000 } ⟨2026, 12, 30⟩ = .nein ∧
    verboteneWette { musterWette with einsatzCent := 50001 } ⟨2026, 12, 30⟩ = .ja ∧
    verboteneWette { musterWette with fussballLiga := some 3 } ⟨2026, 12, 30⟩ = .nein ∧
    verboteneWette { musterWette with fussballLiga := some 4 } ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- § 15 Z 7 erfasst auch Fußball (VwGH Ra 2024/02/0240, ECLI:AT:VWGH:2025:RA2024020240.L00): Ein Spiel der dritten Liga, an dem
    überwiegend Amateure teilnehmen, ist verboten, obwohl die Ligagrenze eingehalten ist. -/
theorem slbg_amateur_fussball :
    verboteneWette { musterWette with fussballLiga := some 3, amateureOderJugend := .ja } ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- Live-Wetten auf Endergebnis, Zwischenergebnis eines Abschnitts und nächstes Tor verbietet § 15 Z 9 nicht, eine sonstige schon. -/
theorem slbg_live_ausnahmen :
    verboteneWette { musterWette with live := some .endergebnis } ⟨2026, 12, 30⟩ = .nein ∧
    verboteneWette { musterWette with live := some .zwischenergebnisAbschnitt } ⟨2026, 12, 30⟩ = .nein ∧
    verboteneWette { musterWette with live := some .naechstesTor } ⟨2026, 12, 30⟩ = .nein ∧
    verboteneWette { musterWette with live := some .sonstige } ⟨2026, 12, 30⟩ = .ja := by
  decide

/-- Mit einer minderjährigen Person als Wettkunden ist jede Wette verboten, auch eine sonst zulässige (§ 15 Z 12). -/
theorem slbg_minderjaehrige_immer_verboten (w : Wette) (stichtag : Datum) (hf : Datum.lt stichtag ⟨2017, 6, 1⟩ = false)
    (h : w.kundeMinderjaehrig = .ja) : verboteneWette w stichtag = .ja := by
  have ja_nein : Wertung.oder .ja .nein = .ja := rfl
  have oder_ja : ∀ x : Wertung, Wertung.oder x .ja = .ja := by intro x; cases x <;> rfl
  simp only [verboteneWette, hf, h, List.foldr, ja_nein, oder_ja, Bool.false_eq_true, ite_false]

example : verboteneWette { musterWette with kundeMinderjaehrig := .ja } ⟨2026, 12, 30⟩ = .ja :=
  slbg_minderjaehrige_immer_verboten _ _ (by decide) rfl

/-! ## § 20 Abs 4 und 5, § 40 Abs 2: Wettkundenkarte -/

/-- § 20 Abs 4: Steht der Ausgabe einer Wettkundenkarte dieser Absatz nicht entgegen? Volljährig ist, wer das 18. Lebensjahr
    vollendet hat. `ja` betrifft nur Alter und Personenbezug; ob eine Sperre entgegensteht (§ 21), ist damit nicht geprüft. -/
def karteAusgebbar (geburt stichtag : Datum) (personenbezogen : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2023, 5, 1⟩ then .offen
  else Wertung.und (Wertung.ofBool (Datum.vollendetAmAnfang geburt stichtag 18)) personenbezogen

/-- Am 18. Geburtstag ist die Ausgabe möglich, am Tag davor nicht. -/
theorem slbg_karte_alter :
    karteAusgebbar ⟨2008, 9, 15⟩ ⟨2026, 9, 14⟩ .ja = .nein ∧ karteAusgebbar ⟨2008, 9, 15⟩ ⟨2026, 9, 15⟩ .ja = .ja := by
  decide

/-- Die fünf Angaben nach § 20 Abs 5. -/
structure Kartenangaben where
  name : Bool
  geburtsdatum : Bool
  ausstellungsdatum : Bool
  aussteller : Bool
  lichtbild : Bool

def Kartenangaben.vollstaendig (k : Kartenangaben) : Bool :=
  k.name && k.geburtsdatum && k.ausstellungsdatum && k.aussteller && k.lichtbild

/-- § 40 Abs 2: Darf die Karte am `stichtag` noch verwendet werden, soweit es um die Angaben nach § 20 Abs 5 geht?
    `ja` betrifft nur diese Angaben; eine nach § 21 Abs 7 einzuziehende Karte (Sperre) bleibt außen vor. -/
def karteVerwendbar (k : Kartenangaben) (ausgestellt stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2023, 5, 1⟩ then .offen
  else if k.vollstaendig then .ja
  else if Datum.lt ausgestellt ⟨2023, 5, 1⟩ then Wertung.ofBool (Datum.le stichtag ⟨2023, 7, 1⟩)
  else .offen

/-- Eine alte Karte ohne Lichtbild darf bis zum 1. Juli 2023 verwendet werden, danach nicht. -/
theorem slbg_karte_uebergang :
    let k : Kartenangaben := ⟨true, true, true, true, false⟩
    karteVerwendbar k ⟨2022, 1, 1⟩ ⟨2023, 7, 1⟩ = .ja ∧ karteVerwendbar k ⟨2022, 1, 1⟩ ⟨2023, 7, 2⟩ = .nein ∧
    karteVerwendbar k ⟨2023, 6, 1⟩ ⟨2026, 1, 1⟩ = .offen := by
  decide

/-! ## § 21: Sperren -/

/-- @key 20001086/p21/abs1/satz2
    @key 20001086/p21/abs2/satz4
    @key 20001086/p21/abs3/satz2
    § 21 Abs 1 bis 3: Muss die Person ausgeschlossen werden? Selbstsperre (Abs 2), Fremdsperre (Abs 3) oder Anhaltspunkte einer
    Gefährdung des Existenzminimums (Abs 1 Satz 2). -/
def ausschlussPflicht (selbstsperre fremdsperre anhaltspunkte : Wertung) : Wertung :=
  Wertung.oder selbstsperre (Wertung.oder fremdsperre anhaltspunkte)

example : ausschlussPflicht .nein .nein .nein = .nein ∧ ausschlussPflicht .ja .nein .nein = .ja ∧
    ausschlussPflicht .nein .nein .offen = .offen := by decide

/-- Die beiden Sperren nach § 21: die Selbstsperre der Person (Abs 2) und die Fremdsperre durch den Wettunternehmer mit ihrem
    Beginn (Abs 3). -/
inductive Sperrart where
  | selbst
  | fremd (beginn : Datum)
  deriving DecidableEq, Repr

/-- @key 20001086/p21/abs2/satz2
    @key 20001086/p21/abs4
    § 21 Abs 2 und 4: Darf die Sperre am `stichtag` aufgehoben werden? Bei der Selbstsperre kommt es nur auf die schriftliche
    Mitteilung an; Zustimmung, Wegfall der Gründe und eine Mindestdauer nennt der Text allein für die Fremdsperre. -/
def aufhebungMoeglich (art : Sperrart) (stichtag : Datum) (mitteilungSchriftlich zustimmung gruendeWeggefallen : Wertung) :
    Wertung :=
  match art with
  | .selbst => if Datum.lt stichtag fassung21Beginn then .offen else mitteilungSchriftlich
  | .fremd beginn => sperreAufhebbar beginn stichtag zustimmung gruendeWeggefallen

/-- Einen Monat nach Beginn lässt sich die Selbstsperre schriftlich aufheben, die Fremdsperre auch mit Zustimmung nicht. -/
theorem slbg_selbstsperre_ohne_mindestdauer :
    aufhebungMoeglich .selbst ⟨2026, 4, 1⟩ .ja .nein .nein = .ja ∧
    aufhebungMoeglich .selbst ⟨2026, 4, 1⟩ .nein .ja .ja = .nein ∧
    aufhebungMoeglich (.fremd ⟨2026, 3, 1⟩) ⟨2026, 4, 1⟩ .ja .ja .ja = .nein := by
  decide

/-- @key 20001086/p21/abs8/satz1
    @key 20001086/p21/abs8/satz2
    § 21 Abs 8: Gilt die Zustimmung der Landesregierung als erteilt? `untersagtAm` ist der Tag, an dem die Untersagung dem
    Wettunternehmer mitgeteilt wurde. `vollstaendig`: mit allen Erkenntnismitteln der Verhängung und den Gründen der Aufhebung
    (Satz 1); was bei einer unvollständigen Mitteilung gilt, sagt der Text nicht. Eine ausdrückliche Zustimmung ist hier nicht
    Gegenstand. -/
def zustimmungsfiktion (vollstaendig : Wertung) (eingelangt : Datum) (untersagtAm : Option Datum) (stichtag : Datum) :
    Wertung :=
  if Datum.lt eingelangt fassung21Beginn then .offen
  else if vollstaendig ≠ .ja then .offen
  else
    let ende := Datum.plusMonate eingelangt 2
    let spaet := fristendeAvg33 ende
    let abgelaufen : Wertung :=
      if Datum.le stichtag ende then .nein else if Datum.le stichtag spaet then .offen else .ja
    match untersagtAm with
    | none => abgelaufen
    | some u =>
      if Datum.le u ende then .nein
      else if Datum.le u spaet then Wertung.und abgelaufen .offen
      else abgelaufen

/-- Schweigt die Behörde, gilt die Zustimmung nach Ablauf der zwei Monate als erteilt (hier endet die Frist rechnerisch am
    Sonntag, 10. Mai 2026, darum ist der Montag offen); eine rechtzeitige Untersagung verhindert
    sie, eine verspätete nicht. -/
theorem slbg_zustimmung_fiktion :
    zustimmungsfiktion .ja ⟨2026, 3, 10⟩ none ⟨2026, 5, 10⟩ = .nein ∧
    zustimmungsfiktion .ja ⟨2026, 3, 10⟩ none ⟨2026, 5, 11⟩ = .offen ∧
    zustimmungsfiktion .ja ⟨2026, 3, 10⟩ none ⟨2026, 5, 12⟩ = .ja ∧
    zustimmungsfiktion .ja ⟨2026, 3, 10⟩ (some ⟨2026, 5, 8⟩) ⟨2026, 8, 1⟩ = .nein ∧
    zustimmungsfiktion .ja ⟨2026, 3, 10⟩ (some ⟨2026, 6, 1⟩) ⟨2026, 8, 1⟩ = .ja ∧
    zustimmungsfiktion .nein ⟨2026, 3, 10⟩ none ⟨2026, 8, 1⟩ = .offen := by
  decide

/-- Die Fiktion ersetzt die Mindestdauer nicht: Bei Sperre seit 1. März 2026 und Zustimmung durch Schweigen ab Mai darf die
    Sperre am 1. Juli 2026 noch nicht aufgehoben werden (§ 21 Abs 4). -/
theorem slbg_fiktion_ersetzt_mindestdauer_nicht :
    sperreAufhebbar ⟨2026, 3, 1⟩ ⟨2026, 7, 1⟩ (zustimmungsfiktion .ja ⟨2026, 3, 10⟩ none ⟨2026, 7, 1⟩) .ja = .nein := by
  decide

/-! ## § 16 Abs 4 und § 24l: fünf Jahre -/

/-- Die Geschäftsbeziehung zum Wettkunden. -/
inductive Beziehung where
  | keine
  | laufend
  | beendet (am : Datum)
  deriving DecidableEq, Repr

/-- Sind am `stichtag` fünf Jahre seit `beginn` vergangen? Am Jahrestag `offen`. -/
def fuenfJahreVorbei (beginn stichtag : Datum) : Wertung :=
  if Datum.lt stichtag (Datum.plusJahre beginn 5) then .nein
  else if Datum.lt (Datum.plusJahre beginn 5) stichtag then .ja
  else .offen

/-- @key 20001086/p16/abs4
    § 16 Abs 4: Steht diese Frist der Löschung der Wettbuchdaten am `stichtag` nicht mehr entgegen? Sie ist eine Untergrenze; ob
    gelöscht werden muss, sagt § 16 Abs 4 nicht (für die Geldwäschedaten ordnet das § 24m Abs 3 an, hier nicht modelliert). -/
def loeschbar (abschluss : Datum) (beziehung : Beziehung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2018, 11, 23⟩ then .offen
  else match beziehung with
    | .keine => fuenfJahreVorbei abschluss stichtag
    | .laufend => Wertung.und (fuenfJahreVorbei abschluss stichtag) .offen
    | .beendet e =>
      let a := fuenfJahreVorbei abschluss stichtag
      let b := fuenfJahreVorbei e stichtag
      if a = b then a else .offen

/-- Ohne Geschäftsbeziehung zählt der Wettabschluss; bei beendeter Beziehung ist zwischen den beiden Anfängen offen. -/
theorem slbg_loeschfrist :
    loeschbar ⟨2021, 4, 1⟩ .keine ⟨2026, 3, 31⟩ = .nein ∧ loeschbar ⟨2021, 4, 1⟩ .keine ⟨2026, 4, 2⟩ = .ja ∧
    loeschbar ⟨2020, 4, 1⟩ (.beendet ⟨2024, 1, 1⟩) ⟨2026, 1, 1⟩ = .offen ∧
    loeschbar ⟨2019, 4, 1⟩ (.beendet ⟨2020, 1, 1⟩) ⟨2026, 1, 1⟩ = .ja ∧
    loeschbar ⟨2024, 4, 1⟩ .laufend ⟨2026, 1, 1⟩ = .nein := by
  decide

/-- @key 20001086/p24l
    § 24l: Muss der Wettunternehmer Kopien und Belege am `stichtag` noch aufbewahren? Ohne Geschäftsbeziehung zählt der Tag der
    gelegentlichen `transaktion`, sonst das Ende der Beziehung. `nein` heißt nur, dass § 24l nicht mehr verpflichtet. -/
def aufbewahrenNoetig (transaktion : Datum) (beziehung : Beziehung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2019, 8, 2⟩ then .offen
  else match beziehung with
    | .keine => Wertung.nicht (fuenfJahreVorbei transaktion stichtag)
    | .laufend => .ja
    | .beendet e => Wertung.nicht (fuenfJahreVorbei e stichtag)

/-- Fünf Jahre ab der gelegentlichen Transaktion bzw. ab dem Ende der Beziehung; während sie läuft, bejaht (im Beispiel). -/
theorem slbg_aufbewahrung_grenze :
    aufbewahrenNoetig ⟨2021, 6, 30⟩ .keine ⟨2026, 6, 29⟩ = .ja ∧
    aufbewahrenNoetig ⟨2021, 6, 30⟩ .keine ⟨2026, 6, 30⟩ = .offen ∧
    aufbewahrenNoetig ⟨2021, 6, 30⟩ .keine ⟨2026, 7, 1⟩ = .nein ∧
    aufbewahrenNoetig ⟨2019, 9, 1⟩ .laufend ⟨2026, 12, 30⟩ = .ja ∧
    aufbewahrenNoetig ⟨2019, 9, 1⟩ (.beendet ⟨2025, 1, 1⟩) ⟨2026, 12, 30⟩ = .ja := by
  decide

/-! ## § 24c Abs 1 und 2: wann die Sorgfaltspflichten greifen -/

/-- Der Anlass nach § 24c Abs 1. Beträge in Euro-Cent: beim Einsatz (Z 2) der Wetteinsatz der verbundenen Wetten, bei Z 3 Einsatz
    und Gewinn zusammen, bei Z 4 der Auszahlungsbetrag. -/
inductive Anlass where
  | kartenausstellung
  | wettannahme (einsatzCent : Nat)
  | gewinnauszahlung (einsatzUndGewinnCent : Nat)
  | guthabenauszahlung (betragCent : Nat)
  deriving DecidableEq, Repr

/-- @key 20001086/p24c/abs1
    @key 20001086/p24c/abs2
    § 24c Abs 1 Z 1 bis 6, Abs 2: Sind die Sorgfaltspflichten anzuwenden? `geldtransferVO`: die Verordnung (EU) 2015/847 ist
    auf die Transaktion anwendbar. `verdachtOderZweifel`: Z 5 oder Z 6. Vor dem 1. Mai 2023 `offen`. -/
def sorgfaltNoetig (a : Anlass) (geldtransferVO verdachtOderZweifel : Wertung) (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2023, 5, 1⟩ then .offen
  else
    let betrag : Wertung :=
      match a with
      | .kartenausstellung => .ja
      | .wettannahme c | .gewinnauszahlung c | .guthabenauszahlung c =>
        if 200000 ≤ c then .ja else if 100000 ≤ c then geldtransferVO else .nein
    Wertung.oder betrag verdachtOderZweifel

/-- 2 000 Euro lösen die Pflicht aus, ein Cent weniger nicht; unter der Geldtransfer-Verordnung schon 1 000 Euro. -/
theorem slbg_sorgfalt_grenzen :
    sorgfaltNoetig (.wettannahme 199999) .nein .nein ⟨2026, 1, 1⟩ = .nein ∧
    sorgfaltNoetig (.wettannahme 200000) .nein .nein ⟨2026, 1, 1⟩ = .ja ∧
    sorgfaltNoetig (.guthabenauszahlung 99999) .ja .nein ⟨2026, 1, 1⟩ = .nein ∧
    sorgfaltNoetig (.gewinnauszahlung 100000) .ja .nein ⟨2026, 1, 1⟩ = .ja := by
  decide

/-- Bei Verdacht oder Zweifeln greift die Pflicht unabhängig von Anlass und Betrag (§ 24c Abs 1 Z 5 und 6). -/
theorem slbg_sorgfalt_verdacht (a : Anlass) (vo : Wertung) (s : Datum) (hf : Datum.lt s ⟨2023, 5, 1⟩ = false) :
    sorgfaltNoetig a vo .ja s = .ja := by
  have oder_ja : ∀ x : Wertung, Wertung.oder x .ja = .ja := by intro x; cases x <;> rfl
  simp only [sorgfaltNoetig, hf, oder_ja, Bool.false_eq_true, ite_false]

example : sorgfaltNoetig (.wettannahme 100) .nein .ja ⟨2026, 1, 1⟩ = .ja := slbg_sorgfalt_verdacht _ _ _ (by decide)

/-! ## § 18 Abs 1: Betrieb nach dem Ausscheiden der verantwortlichen Person -/

/-- Ergebnis der Übergangsregel des § 18 Abs 1. -/
inductive Uebergangsbetrieb where
  | erlaubt
  | nichtErlaubt
  /-- Die Behörde hat über die neue Person entschieden; die Übergangsregel gilt nicht mehr. -/
  | behoerdeHatEntschieden
  | offen
  deriving DecidableEq, Repr

/-- § 18 Abs 1 Satz 5: Darf die Wettannahmestelle am `stichtag` weiter betrieben werden, nachdem die verantwortliche Person am
    `ausgeschieden` ausgeschieden ist? -/
def uebergangsbetrieb (ausgeschieden : Datum) (entschiedenAm : Option Datum) (gehilfeSichert : Wertung) (stichtag : Datum) :
    Uebergangsbetrieb :=
  if Datum.lt ausgeschieden ⟨2017, 6, 1⟩ then .offen
  else if (entschiedenAm.map (Datum.le · stichtag)).getD false then .behoerdeHatEntschieden
  else
    let ende := Datum.plusTage ausgeschieden 28
    if Datum.lt (fristendeAvg33 ende) stichtag then .nichtErlaubt
    else match gehilfeSichert with
      | .nein => .nichtErlaubt
      | .offen => .offen
      | .ja => if Datum.le stichtag ende then .erlaubt else .offen

/-- Vier Wochen, und nur mit einem Gehilfen der ausgeschiedenen Person. -/
theorem slbg_uebergangsbetrieb_vier_wochen :
    uebergangsbetrieb ⟨2026, 3, 2⟩ none .ja ⟨2026, 3, 30⟩ = .erlaubt ∧
    uebergangsbetrieb ⟨2026, 3, 2⟩ none .ja ⟨2026, 3, 31⟩ = .nichtErlaubt ∧
    uebergangsbetrieb ⟨2026, 3, 2⟩ none .nein ⟨2026, 3, 3⟩ = .nichtErlaubt ∧
    uebergangsbetrieb ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) .ja ⟨2026, 3, 12⟩ = .behoerdeHatEntschieden := by
  decide

end AustrianLawLean.SlbgWettUG
