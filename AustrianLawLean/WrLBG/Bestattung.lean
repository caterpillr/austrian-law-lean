import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Leichen- und Bestattungsgesetz: Bestattungspflicht, Bestattungsart, Enterdigung, Grabstellenrecht (§§ 18, 19, 27, 28, 30)

Quelle: RIS, Wiener Leichen- und Bestattungsgesetz (Wr. LBG), Gesetzesnummer 20000276, Fassung vom 13. Dezember 2026,
CC BY 4.0. Zitiert werden § 18 (`LWI40016400`, gilt seit 14. 12. 2023), § 19 (`LWI40016401`, seit 14. 12. 2023), § 27
(`LWI40005139`, seit 1. 1. 2014), § 28 (`LWI40012877`, seit 29. 9. 2018), § 30 (`LWI40016406`, seit 14. 12. 2023) und § 36
(`LWI40016408`, seit 14. 12. 2023).

**§ 19 Abs 4 bis 6:** „(4) Zulässige Bestattungsarten sind ausschließlich die Erdbestattung und Feuerbestattung
(Einäscherung). (5) Die nahen Angehörigen haben die Bestattung bzw. Aufbewahrung in einer Urne (§ 25a) zu veranlassen.
Nahe Angehörige der verstorbenen Person im Sinne dieses Gesetzes sind: 1. die Ehegattin oder der Ehegatte, die oder der
mit der verstorbenen Person in aufrechter Ehe gelebt hat, 2. die eingetragene Partnerin oder der eingetragene Partner,
die oder der mit der verstorbenen Person in aufrechter Partnerschaft gelebt hat, 3. die Verwandten in gerader Linie und
4. die Geschwister. (6) Ist nach Ablauf von fünf Tagen ab Ausstellung der Todesbescheinigung die Bestattung einer Leiche
bzw. die Aufbewahrung in einer Urne (§ 25a) von niemandem veranlasst worden, hat der Magistrat die Bestattung (Erd- oder
Feuerbestattung) in einer Bestattungsanlage zu veranlassen. Fällt das Fristende auf einen Samstag, Sonntag oder
gesetzlichen Feiertag, endet die Frist am nächsten Werktag. Die Stadt Wien hat die Kosten der Bestattung nur dann und
nur so weit zu tragen, als sie weder durch Dritte zu leisten sind noch in der Verlassenschaft ihre Deckung finden.“

**§ 28** (Auszug): „(1) Die Erd- oder Feuerbestattung (Einäscherung) einer Leiche in einer Bestattungsanlage ist nur
zulässig, wenn Folgendes vorliegt: 1. Todesbescheinigung, 2. Nachweis der nach den personenstandsrechtlichen
Vorschriften erfolgten Beurkundung des Sterbefalls. (2) Für die Bestattungsart ist eine letztwillige Verfügung oder
sonstige Willenserklärung der verstorbenen Person maßgebend. Hat die verstorbene Person über die Bestattungsart nicht
verfügt, so obliegt die Entscheidung über die Bestattungsart der Person, die die Bestattung beauftragt hat. (3) Abs. 2
gilt nicht für Leichen nach §§ 19 Abs. 6 und 30 Abs. 2. (4) Abs. 1 gilt nicht für von der Totenbeschau ausgenommene
Leichen gemäß § 1 Abs. 5.“

**§ 30 Abs 2 und 3** (Auszug): „(2) Leichen von Personen, die nach dem jeweiligen Stand der medizinischen Wissenschaft an
Krankheiten litten, welche eine Lebensgefahr für die Allgemeinheit darstellen, sind der Feuerbestattung zuzuführen.
Folgende Krankheiten fallen jedenfalls darunter: Hautmilzbrand, Pest, Virales hämorrhagisches Fieber, Lungenmilzbrand
(Anthrax) und Blattern (Pocken). (3) Der Magistrat hat die Feuerbestattung der Leichen nach Abs. 2 zu veranlassen. Die
Kosten für die Einäscherung dieser Leichen und anschließende Bestattung der Leichenasche hat die Stadt Wien zu tragen.“

**§ 18 Abs 1 bis 3** (Auszug): „(1) Die Enterdigung von Leichen aus Grabstellen aller Art bedarf der Bewilligung des
Magistrats, wenn deren Todeszeitpunkt weniger als ein halbes Jahr zurückliegt. […] (2) Die Enterdigung von Leichen aus
Grabstellen aller Art, wenn deren Todeszeitpunkt mehr als ein halbes Jahr zurückliegt, ist dem Magistrat schriftlich
anzuzeigen. Mit der Anzeige ist die Zustimmung des Rechtsträgers der Bestattungsanlage nachzuweisen. Die Enterdigung
ist zulässig, wenn sie nicht innerhalb von drei Tagen ab Einlangen der Anzeige und der vollständigen Unterlagen vom
Magistrat untersagt wird. […] (3) Enterdigungen von Leichen in bereits aufgelassenen Bestattungsanlagen sind dem
Magistrat schriftlich anzuzeigen. Die Enterdigung ist zulässig, wenn sie nicht innerhalb von drei Tagen ab Einlangen der
Anzeige und der vollständigen Unterlagen vom Magistrat untersagt wird.“

**§ 27 Abs 1 bis 3** (Grabstellenrecht): „(1) Das Recht an einer Grabstelle (Grabstellenrecht) in einer Bestattungsanlage
ist ein privat-rechtliches Benützungsrecht. (2) Das Benützungsrecht geht von Todes wegen über. (3) Eine Übertragung des
Benützungsrechtes zu Lebzeiten eines Benützungsberechtigten setzt voraus, dass dieser allein benützungsberechtigt ist.
Die Übertragung kann nur auf eine Ehepartnerin oder einen Ehepartner, eine eingetragene Partnerin oder einen
eingetragenen Partner, eine Lebensgefährtin oder einen Lebensgefährten, einen Elternteil, ein Kind, ein Enkelkind, eine
Schwester oder einen Bruder erfolgen.“

**§ 36 Abs 1 Z 6, Abs 2** (Auszug): Verwaltungsübertretung, „sofern keine gerichtlich strafbare Handlung vorliegt“, begeht,
wer „die Enterdigung einer Leiche ohne die erforderliche Bewilligung gemäß § 18 Abs. 1 oder ohne die erforderliche
Anzeige gemäß § 18 Abs. 2 und 3 vornimmt“; Geldstrafe „bis zu 20 000 Euro“ (siehe `WrLBG.Totenbeschau.strafeHoechstCent`).

## Lesarten

* **Fristen im Zeitablauf:** § 19 Abs 6 („Ablauf von fünf Tagen ab Ausstellung der Todesbescheinigung“) rechnet das Modell
  wie die Tagesfristen der Bibliothek: Der Tag der Ausstellung zählt nicht, das rechnerische Fristende ist Ausstellung
  plus fünf Tage; die Pflicht des Magistrats besteht ab dem Tag danach. Das Wr. LBG enthält dazu keine allgemeine
  Fristenregel; nur die Verschiebung bei Samstag, Sonntag und Feiertag steht im Gesetz (*Lesart*, keine Rechtsprechung).
  Für die drei Tage des § 18 Abs 2 und 3 zählt der Tag des Einlangens ebenso nicht; ob ihr Ende an einem Samstag, Sonntag
  oder Feiertag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG, für materiellrechtliche Fristen auch Art 5 EuFrÜb, siehe
  `Grundlagen/Fristende.lean`), sagt das Wr. LBG nicht, und eine Entscheidung dazu wurde nicht gefunden: Das Modell rechnet beide Enden und gibt dazwischen `offen` (`untersagungsfristEnde`, `enterdigung_wochenende_offen`).
* **„Gesetzlicher Feiertag“** (§ 19 Abs 6) sind die Feiertage des § 7 ARG (`ARG.Feiertage.feiertage`): Karfreitag und der
  24. Dezember sind es nicht. Das Wr. LBG verweist nicht auf das ARG (*Lesart*).
* **„Nächster Werktag“** (§ 19 Abs 6 Satz 2): Ob der Samstag ein Werktag ist, sagt das Gesetz nicht, obwohl es ihn als
  Fristende ausdrücklich nennt. Das Modell hat dafür den Parameter `samstagWerktag`. Beide Lesarten unterscheiden sich nur,
  wenn die Lesart „Samstag ist Werktag“ an einem Samstag endet (`lesarten_nur_am_samstag`), etwa wenn das rechnerische
  Ende ein Feiertag am Donnerstag oder Freitag ist (`fristende_lesarten_weichen_ab`, `fristende_lesarten_donnerstag`).
* **„In aufrechter Ehe gelebt hat“** (§ 19 Abs 5 Z 1, 2): Das Modell liest: Die Ehe oder eingetragene Partnerschaft
  bestand aufrecht (nicht geschieden, nicht aufgelöst); ein gemeinsamer Haushalt ist nicht verlangt (*Lesart*; wer so
  nicht verbunden war, ist nicht naher Angehöriger im Sinn der Z 1 und 2, `Verhaeltnis.sonstige`).
* **Kosten (§ 19 Abs 6 Satz 3):** „durch Dritte zu leisten“ und „in der Verlassenschaft ihre Deckung finden“ sind Beträge,
  die der Aufrufer angibt; das Modell rechnet nur den Rest (*Lesart*: beide Beträge werden zusammen abgezogen).
* **Kosten bei Seuchenleichen (§ 30 Abs 3 Satz 2):** Die Kosten für Einäscherung und Bestattung der Asche „hat die Stadt Wien
  zu tragen“, ohne Abzug. Treffen § 19 Abs 6 und § 30 Abs 3 zusammen, liest das Modell § 30 Abs 3 als die speziellere Regel
  (*Lesart*; den Unterschied zeigt `seuche_ohne_abzug`).
* **Krankheitsgefahr** (§ 30 Abs 2): `gefahrKrankheit` ist eine Tatsache der Eingabe; für die im Gesetz mit „jedenfalls“
  aufgezählten Krankheiten steht sie fest, für andere Krankheiten ist die Einschätzung nach dem Stand der Wissenschaft
  Sache dessen, der die Eingabe füllt (*Lesart*).
* **Halbes Jahr** (§ 18 Abs 1 und 2): sechs Monate (`Datum.plusMonate`, Klemmung am Monatsende). Das Gesetz knüpft an den
  „Todeszeitpunkt“, das Modell rechnet in Tagen: An dem Tag, an dem sechs Monate seit dem Todestag erreicht sind, hängt
  „weniger als“ oder „mehr als“ an der Uhrzeit; das Modell antwortet dort `none` (`enterdigungsweg_genau_halbes_jahr`).
* **Aufgelassene Bestattungsanlagen** (§ 18 Abs 3): Anzeige ohne Zeitgrenze. Liegt der Tod weniger als ein halbes Jahr
  zurück, sagt das Gesetz nicht, wie sich Abs 3 zur Bewilligung nach Abs 1 verhält; das Modell antwortet `none`.

## Rechtsprechung

Abgefragt (ris.py, mit RIS-Gate): `judikatur "LeichenbestattungsG Wr. 2004"` bei Vwgh (18 Rechtssätze), Vfgh (0), Lvwg
(3); Suchworte ‚Leichen- und Bestattungsgesetz‘ bei Justiz (0). Die Rechtssätze betreffen nur Privatbegräbnisstätten und
Bestattungsanlagen (siehe `WrLBG/Urne.lean`); bei der Abfrage nach der Norm wurde zu §§ 18, 19, 27, 28 und 30 keine
Rechtsprechung gefunden.

## Befunde

* **Nähe ist nicht gleich Nähe:** Lebensgefährten sind keine nahen Angehörigen des § 19 Abs 5, dürfen aber ein
  Grabstellenrecht nach § 27 Abs 3 übernommen bekommen (`lebensgefaehrte_unterschied`); Enkelkinder und Geschwister sind
  in beiden Kreisen (`enkelkind_in_beiden`).
* **Fünf Tage und der Feiertag:** Die Frist endet nie vor dem fünften Tag nach der Ausstellung (`fristende_ge_roh`) und
  fällt sie auf einen Werktag, bleibt es dabei (`fristende_werktag`). Beispiel: Ausgestellt am Montag, 14. Dezember
  2026, endet die Frist am Montag, 21. Dezember 2026 (`fristende_beispiel_wochenende`).
* **Bei der Bestattung nach § 19 Abs 6 zahlt die Stadt nur den Rest** (`stadt_kosten_null_gdw`, ausgewiesen): Reichen Nachlass und
  Dritte aus, zahlt Wien nichts. Anders bei Seuchenleichen: Dort trägt Wien die Kosten für Einäscherung und Bestattung der Asche ohne Abzug (`seuche_ohne_abzug`).
* **Letzter Wille vor Auftraggeber, Seuche vor beiden** (`seuche_feuerpflicht`, `verfuegung_geht_vor`,
  `auftraggeber_ohne_verfuegung`).
* **Aufgelassene Anlagen:** Liegt der Tod mehr als ein halbes Jahr zurück, ist dort die Anzeige zu erstatten (Beispiele in `enterdigungsweg_aufgelassen`).

## Nicht modelliert

* §§ 14 bis 17 (Leichentransport), § 26 (Aufsicht), §§ 37 bis 40 (Rechtsmittel, Sprache, Inkrafttreten, Vollziehung und
  Übergangsbestimmungen).
* § 18 Abs 4 (Auflagen und Aufträge des Magistrats, Gesundheitsgefahr), die Versagung nach Abs 1 Satz 3 und das
  Untersagen nach Abs 2 Satz 4 (die Ausübung des Untersagungsrechts: Parameter `untersagtAm`).
* § 19 Abs 1 und 2 (Bestattungspflicht für Gebeine, Körperteile; Ausnahmen) und Abs 3 (Bestattung nur in Anlagen; für die
  Asche in `WrLBG/Urne.lean`, `WrLBG.Urne.verwendungStehtNichtEntgegen`), § 20 bis 24
  (Bestattungsanlagen), § 27 Abs 1, 2 und 4 (Rechtsnatur, Übergang von Todes wegen, Ende des Rechts), §§ 29 und 30 Abs 1, 4
  bis 7 (Durchführung; Abs 5 bis 7 siehe `WrLBG/Urne.lean`), §§ 31 bis 35 (Pflichten der Rechtsträger), Strafhöhe im
  Einzelfall.
* Wer im Einzelfall Verwandter in gerader Linie ist (Adoptiv- und Stiefverhältnisse).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 27, 28, 30 Abs 2 und 3 Wiener Leichen- und Bestattungsgesetz (fünf Tage mit Wochenend- und Feiertagsregel, Kosten der Stadt, Bestattungsart, Enterdigung, nahe Angehörige) | `fristende_ge_roh`, `fristende_lesarten_weichen_ab`, `lesarten_nur_am_samstag`, `seuche_ohne_abzug`

namespace AustrianLawLean.WrLBG.Bestattung

open AustrianLawLean.AVG.Fristen
open AustrianLawLean.Grundlagen.Wertung Wertung

/-! ## § 19 Abs 5 und § 27 Abs 3: Angehörige -/

/-- Das Verhältnis einer Person zur verstorbenen Person (Pflichtfeld). -/
inductive Verhaeltnis where
  /-- Ehegattin oder Ehegatte; die Ehe bestand aufrecht (siehe Lesarten). -/
  | ehegatte
  /-- Eingetragene Partnerin oder eingetragener Partner; die Partnerschaft bestand aufrecht. -/
  | eingetragenerPartner
  /-- Elternteil. -/
  | elternteil
  /-- Kind. -/
  | kind
  /-- Enkelkind. -/
  | enkelkind
  /-- Anderer Verwandter in gerader Linie (Großeltern, Urenkel und weiter). -/
  | andererVerwandterGeraderLinie
  /-- Schwester oder Bruder. -/
  | geschwister
  /-- Lebensgefährtin oder Lebensgefährte. -/
  | lebensgefaehrte
  /-- Alle anderen, auch frühere Ehegatten, Onkel, Tanten, Nichten, Freunde. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 19 Abs 5 Satz 2: nahe Angehörige sind Ehegatte und eingetragener Partner (in aufrechter Ehe oder Partnerschaft),
    Verwandte in gerader Linie und Geschwister. Lebensgefährten gehören nicht dazu. -/
def naherAngehoeriger : Verhaeltnis → Bool
  | .ehegatte | .eingetragenerPartner | .elternteil | .kind | .enkelkind | .andererVerwandterGeraderLinie
  | .geschwister => true
  | .lebensgefaehrte | .sonstige => false

/-- § 27 Abs 3 Satz 2: Eine Übertragung des Grabstellenrechts zu Lebzeiten ist nur auf Ehepartner, eingetragenen Partner,
    Lebensgefährten, Elternteil, Kind, Enkelkind, Schwester oder Bruder möglich. -/
def uebertragungsempfaenger : Verhaeltnis → Bool
  | .ehegatte | .eingetragenerPartner | .lebensgefaehrte | .elternteil | .kind | .enkelkind | .geschwister => true
  | .andererVerwandterGeraderLinie | .sonstige => false

/-- § 27 Abs 3: Die Übertragung zu Lebzeiten setzt voraus, dass die Berechtigte allein benützungsberechtigt ist, und
    geht nur an den Kreis des Satzes 2. Beides sind notwendige Bedingungen: `true` heißt nur, § 27 Abs 3 steht der
    Übertragung nicht entgegen (weitere Voraussetzungen, etwa der Friedhofsordnung, sind nicht geprüft). -/
def uebertragungStehtNichtEntgegen (alleinBerechtigt : Bool) (empfaenger : Verhaeltnis) : Bool :=
  alleinBerechtigt && uebertragungsempfaenger empfaenger

/-- Ausgewiesen (Auswertung der Definitionen). Der Kreis der Lebensgefährten ist der Unterschied zwischen den beiden Kreisen: Lebensgefährten sind nicht nahe
    Angehörige (§ 19 Abs 5), aber mögliche Empfänger eines Grabstellenrechts (§ 27 Abs 3). -/
theorem lebensgefaehrte_unterschied :
    naherAngehoeriger .lebensgefaehrte = false ∧ uebertragungsempfaenger .lebensgefaehrte = true := by decide

/-- Enkelkinder und Geschwister gehören zu beiden Kreisen (Enkelkinder als Verwandte in gerader Linie und als genannte
    Empfänger, Geschwister als genannte Gruppe in beiden Bestimmungen). -/
theorem enkelkind_in_beiden :
    naherAngehoeriger .enkelkind = true ∧ uebertragungsempfaenger .enkelkind = true ∧
    naherAngehoeriger .geschwister = true ∧ uebertragungsempfaenger .geschwister = true := by decide

/-- (ausgewiesen: entfaltet die beiden Aufzählungen) Der andere Verwandte in gerader Linie (etwa eine Großmutter) ist naher Angehöriger, aber kein Empfänger nach § 27
    Abs 3 (der Wortlaut nennt nur Elternteil, Kind und Enkelkind). -/
theorem grossmutter_unterschied :
    naherAngehoeriger .andererVerwandterGeraderLinie = true ∧
    uebertragungsempfaenger .andererVerwandterGeraderLinie = false := by decide

/-- § 27 Abs 3 Satz 1: Wer nicht allein berechtigt ist, kann das Recht zu Lebzeiten an niemanden übertragen. -/
theorem uebertragung_nicht_allein (v : Verhaeltnis) : uebertragungStehtNichtEntgegen false v = false := by
  simp [uebertragungStehtNichtEntgegen]

/-- Beispiel zu § 27 Abs 3: Bei Alleinberechtigung steht Abs 3 der Übertragung an die Lebensgefährtin nicht entgegen, an einen Freund schon. -/
theorem uebertragung_beispiele :
    uebertragungStehtNichtEntgegen true .lebensgefaehrte = true ∧ uebertragungStehtNichtEntgegen true .sonstige = false := by decide

/-! ## § 19 Abs 6: Frist von fünf Tagen und Eintritt der Stadt Wien -/

/-- Ein gesetzlicher Feiertag (§ 7 ARG, jedes Jahr aus dem Datum selbst; Lesart, siehe Kopf). Karfreitag und der 24. Dezember
    sind keine. -/
def feiertag (t : Tag) : Bool := ARG.Feiertage.istFeiertag (Grundlagen.Datum.ofTag t)

/-- § 19 Abs 6 Satz 2: Fällt das Fristende auf diesen Tag, verschiebt es sich: Samstag, Sonntag oder gesetzlicher Feiertag. -/
def endetNicht (t : Tag) : Bool := decide (5 ≤ wtNr t) || feiertag t

/-- Kein Werktag: Sonntag, gesetzlicher Feiertag und, je nach Lesart, der Samstag. -/
def keinWerktag (samstagWerktag : Bool) (t : Tag) : Bool :=
  wtNr t == 6 || feiertag t || (!samstagWerktag && wtNr t == 5)

/-- Der erste Werktag ab `t` (einschließlich), über den Baustein `Grundlagen.Fristende.verschiebeP`; `n` ist nur die Obergrenze
    der Suche (Termination). -/
def ersterWerktag (samstagWerktag : Bool) (n : Nat) (t : Tag) : Tag :=
  Grundlagen.Fristende.verschiebeP (keinWerktag samstagWerktag) n t

/-- § 19 Abs 6 Satz 1 und 2: das Ende der Frist von fünf Tagen ab Ausstellung der Todesbescheinigung. Das rechnerische
    Ende ist der Tag der Ausstellung plus fünf Tage; fällt es auf einen Samstag, Sonntag oder gesetzlichen Feiertag, endet
    die Frist „am nächsten Werktag“, das ist der erste Werktag danach. -/
def fristEnde (samstagWerktag : Bool) (ausstellung : Datum) : Tag :=
  let roh := ausstellung.toTag + 5
  if endetNicht roh then ersterWerktag samstagWerktag 14 (roh + 1) else roh

/-- § 19 Abs 6 Satz 1 und § 30 Abs 3 Satz 1: Muss der Magistrat die Bestattung veranlassen? Bei einer Leiche nach § 30 Abs 2
    (`seuche`) stets die Feuerbestattung, ohne Frist; sonst, wenn „nach Ablauf“ der Frist (am Tag nach dem Fristende oder
    später) niemand die Bestattung oder Urnenaufbewahrung veranlasst hat. -/
def magistratMussVeranlassen (samstagWerktag seuche : Bool) (ausstellung heute : Datum) (jemandHatVeranlasst : Bool) : Bool :=
  seuche || (!jemandHatVeranlasst && decide (fristEnde samstagWerktag ausstellung < heute.toTag))

/-- (ausgewiesen: entfaltet `magistratMussVeranlassen`) § 30 Abs 3 Satz 1: Bei einer Seuchenleiche hängt die Pflicht des Magistrats weder an der Frist noch daran, ob jemand schon
    etwas veranlasst hat. -/
theorem seuche_magistrat_sofort (b v : Bool) (a h : Datum) : magistratMussVeranlassen b true a h v = true := by
  simp [magistratMussVeranlassen]

/-- Das Fristende liegt nie vor dem rechnerischen Ende (Ausstellung plus fünf Tage). -/
theorem fristende_ge_roh (b : Bool) (a : Datum) : a.toTag + 5 ≤ fristEnde b a := by
  simp only [fristEnde]
  split
  · exact Nat.le_trans (Nat.le_succ _) (Grundlagen.Fristende.verschiebeP_nie_frueher _ 14 _)
  · exact Nat.le_refl _

/-- Fällt das rechnerische Ende weder auf Samstag noch Sonntag noch Feiertag, ist es das Fristende. -/
theorem fristende_werktag (b : Bool) (a : Datum) (h : endetNicht (a.toTag + 5) = false) :
    fristEnde b a = a.toTag + 5 := by
  simp [fristEnde, h]

/-- Zwei Suchen, von denen die zweite mehr Tage überspringt, enden gleich, wenn der Endtag der ersten auch für die zweite nur
    dann übersprungen wird, wenn er es für die erste wird. -/
theorem verschiebeP_gleich (fr fr' : Tag → Bool) (h : ∀ t, fr t = true → fr' t = true) :
    ∀ (n t : Nat), fr' (Grundlagen.Fristende.verschiebeP fr n t) = fr (Grundlagen.Fristende.verschiebeP fr n t) →
      Grundlagen.Fristende.verschiebeP fr' n t = Grundlagen.Fristende.verschiebeP fr n t := by
  intro n
  induction n with
  | zero => intro t _; rfl
  | succ n ih =>
    intro t ht
    cases hf : fr t with
    | true =>
      simp only [Grundlagen.Fristende.verschiebeP, hf, h t hf, ite_true] at ht ⊢
      exact ih (t + 1) ht
    | false =>
      simp only [Grundlagen.Fristende.verschiebeP, hf, Bool.false_eq_true, ite_false] at ht ⊢
      simp [ht]

/-- Die beiden Lesarten zum Samstag unterscheiden sich nur, wenn die Lesart „Samstag ist Werktag“ an einem Samstag endet. -/
theorem lesarten_nur_am_samstag (a : Datum) (h : wtNr (fristEnde true a) ≠ 5) : fristEnde false a = fristEnde true a := by
  unfold fristEnde at h ⊢
  by_cases hr : endetNicht (a.toTag + 5) = true
  · simp only [hr, ite_true] at h ⊢
    unfold ersterWerktag at h ⊢
    have h5 : (wtNr (Grundlagen.Fristende.verschiebeP (keinWerktag true) 14 (a.toTag + 5 + 1)) == 5) = false := by
      simpa using h
    apply verschiebeP_gleich
    · intro t ht
      simp only [keinWerktag, Bool.not_true, Bool.false_and, Bool.or_false] at ht
      simp [keinWerktag, ht]
    · simp [keinWerktag, h5]
  · simp [hr]

/-- Beispiel: Ausgestellt am Montag, 14. Dezember 2026; fünf Tage später ist Samstag, 19. Dezember; die Frist endet am
    Montag, 21. Dezember 2026 (beide Lesarten zum Samstag). Am 21. Dezember muss der Magistrat noch nicht eintreten, am
    22. Dezember schon, wenn niemand etwas veranlasst hat. -/
theorem fristende_beispiel_wochenende :
    fristEnde false ⟨2026, 12, 14⟩ = Datum.toTag ⟨2026, 12, 21⟩ ∧
    fristEnde true ⟨2026, 12, 14⟩ = Datum.toTag ⟨2026, 12, 21⟩ ∧
    magistratMussVeranlassen false false ⟨2026, 12, 14⟩ ⟨2026, 12, 21⟩ false = false ∧
    magistratMussVeranlassen false false ⟨2026, 12, 14⟩ ⟨2026, 12, 22⟩ false = true ∧
    magistratMussVeranlassen false false ⟨2026, 12, 14⟩ ⟨2026, 12, 22⟩ true = false := by decide +kernel

/-- Beispiel für ein Fristende an einem Werktag: Ausgestellt am Mittwoch, 2. Dezember 2026, endet die Frist am Montag,
    7. Dezember 2026 (kein Verschieben). -/
theorem fristende_beispiel_werktag : fristEnde false ⟨2026, 12, 2⟩ = Datum.toTag ⟨2026, 12, 7⟩ := by decide +kernel

/-- Beispiel mit Feiertag: Ausgestellt am Sonntag, 20. Dezember 2026, ist das rechnerische Ende Freitag, 25. Dezember
    (Weihnachten); der Stephanstag fällt auf den Samstag. Das Ende ist Montag, 28. Dezember 2026. -/
theorem fristende_beispiel_weihnachten : fristEnde false ⟨2026, 12, 20⟩ = Datum.toTag ⟨2026, 12, 28⟩ := by
  decide +kernel

/-- Die Feiertage kommen aus dem Jahr des Tages selbst: Ausgestellt am 20. Dezember 2028, endet die Frist nach Weihnachten
    und Stephanstag am Mittwoch, 27. Dezember 2028. -/
theorem fristende_beispiel_2028 : fristEnde false ⟨2028, 12, 20⟩ = Datum.toTag ⟨2028, 12, 27⟩ := by decide +kernel

/-- Die Lesarten zum Samstag weichen ab: Ausgestellt am Sonntag, 26. April 2026, ist das rechnerische Ende Freitag, 1. Mai
    2026 (Staatsfeiertag). Ist der Samstag ein Werktag, endet die Frist am Samstag, 2. Mai; sonst am Montag, 4. Mai. -/
theorem fristende_lesarten_weichen_ab :
    fristEnde true ⟨2026, 4, 26⟩ = Datum.toTag ⟨2026, 5, 2⟩ ∧
    fristEnde false ⟨2026, 4, 26⟩ = Datum.toTag ⟨2026, 5, 4⟩ := by decide +kernel

/-- Sie weichen auch ab, wenn das rechnerische Ende ein Donnerstag ist: Ausgestellt am Samstag, 20. Dezember 2025; der
    25. und 26. Dezember sind Feiertage. -/
theorem fristende_lesarten_donnerstag :
    fristEnde true ⟨2025, 12, 20⟩ = Datum.toTag ⟨2025, 12, 27⟩ ∧
    fristEnde false ⟨2025, 12, 20⟩ = Datum.toTag ⟨2025, 12, 29⟩ := by decide +kernel

/-- § 19 Abs 6 Satz 3: Der Teil der Bestattungskosten (in Cent), den die Stadt Wien trägt: nur so weit, als die Kosten
    weder durch Dritte zu leisten noch in der Verlassenschaft gedeckt sind (Lesart: beide Beträge werden zusammen
    abgezogen). -/
def stadtKosten (gesamt dritte verlassenschaft : Nat) : Nat := gesamt - (dritte + verlassenschaft)

/-- Die Stadt trägt beim Rest nie mehr als die Gesamtkosten. -/
theorem stadt_kosten_hoechstens_gesamt (g d v : Nat) : stadtKosten g d v ≤ g := by
  unfold stadtKosten; omega

/-- (ausgewiesen: Arithmetik zu `stadtKosten`) Die Stadt trägt vom Rest nichts genau dann, wenn Dritte und Verlassenschaft zusammen die Kosten decken. -/
theorem stadt_kosten_null_gdw (g d v : Nat) : stadtKosten g d v = 0 ↔ g ≤ d + v := by
  unfold stadtKosten; omega

/-- § 19 Abs 6 Satz 3 und § 30 Abs 3 Satz 2: der Anteil der Stadt Wien an den Kosten (in Cent). Bei einer Leiche nach § 30
    Abs 2 (`seuche`) die ganzen Kosten von Einäscherung und Bestattung der Asche (Lesart zum Vorrang, siehe Kopf); sonst bei
    einer Bestattung nach § 19 Abs 6 der Rest; `none`: Keine der beiden Bestimmungen ist anwendbar, über die Kosten sagen sie
    nichts. -/
def stadtAnteil (seuche magistratBestattung : Bool) (gesamt dritte verlassenschaft : Nat) : Option Nat :=
  if seuche then some gesamt
  else if magistratBestattung then some (stadtKosten gesamt dritte verlassenschaft)
  else none

/-- § 30 Abs 3 Satz 2 gegen § 19 Abs 6 Satz 3: Bei einer Seuchenleiche wird nichts abgezogen, sonst schon. -/
theorem seuche_ohne_abzug :
    stadtAnteil true true 380000 50000 150000 = some 380000 ∧
    stadtAnteil false true 380000 50000 150000 = some 180000 ∧
    stadtAnteil true false 380000 500000 0 = some 380000 ∧
    stadtAnteil false false 380000 0 0 = none := by decide

/-- Beispiel: Kosten 3 800 Euro, Dritte zahlen 500 Euro, die Verlassenschaft 1 500 Euro: Wien trägt 1 800 Euro (in
    Cent). Der Rest wird gedeckt, die Summe stimmt. -/
theorem stadt_kosten_beispiel :
    stadtKosten 380000 50000 150000 = 180000 ∧ stadtKosten 380000 50000 150000 + 50000 + 150000 = 380000 := by decide

/-- Grenze beidseitig: Decken Dritte und Verlassenschaft genau 3 800 Euro, trägt Wien nichts; fehlt ein Cent, trägt Wien
    einen Cent. -/
theorem stadt_kosten_grenze :
    stadtKosten 380000 100000 280000 = 0 ∧ stadtKosten 380000 100000 279999 = 1 := by decide

/-! ## § 28 Abs 2 und 3, § 30 Abs 2 und 3: Bestattungsart -/

/-- § 19 Abs 4: die einzigen zulässigen Bestattungsarten. -/
inductive Art where
  | erdbestattung
  | feuerbestattung
  deriving DecidableEq, Repr

/-- Wer die Bestattungsart bestimmt. -/
inductive Massgeblich where
  /-- § 30 Abs 2 und 3: Die Leiche ist der Feuerbestattung zuzuführen; weder Verfügung noch Auftraggeber entscheiden. -/
  | feuerpflicht
  /-- § 28 Abs 3: Bei einer Bestattung nach § 19 Abs 6 gilt Abs 2 nicht; das Gesetz sagt nicht, wer zwischen Erd- und
      Feuerbestattung entscheidet („Erd- oder Feuerbestattung“): nicht geregelt, nicht „frei“. -/
  | nichtGeregelt
  /-- § 28 Abs 2 Satz 1: Die letztwillige Verfügung oder sonstige Willenserklärung der verstorbenen Person ist maßgebend. -/
  | verfuegung (a : Art)
  /-- § 28 Abs 2 Satz 2: Hat die verstorbene Person nicht verfügt, entscheidet die Person, die die Bestattung beauftragt hat. -/
  | auftraggeber (a : Art)
  deriving DecidableEq, Repr

/-- Tatsachen zur Bestattungsart (Pflichtfelder). -/
structure Bestattungsart where
  /-- Die Leiche gehört zu einer Person mit einer Krankheit, die nach dem Stand der medizinischen Wissenschaft eine
      Lebensgefahr für die Allgemeinheit darstellt (§ 30 Abs 2; Hautmilzbrand, Pest, Virales hämorrhagisches Fieber,
      Lungenmilzbrand, Blattern jedenfalls). -/
  gefahrKrankheit : Bool
  /-- Der Magistrat hat die Bestattung nach § 19 Abs 6 zu veranlassen. -/
  magistratBestattung : Bool
  /-- Die verstorbene Person hat über die Bestattungsart verfügt: ihre Wahl (`none`: nicht verfügt). -/
  verfuegung : Option Art
  /-- Die Wahl der Person, die die Bestattung beauftragt hat. -/
  auftraggeberWahl : Art
  deriving Repr

/-- § 28 Abs 2 und 3 und § 30 Abs 2: Wer bestimmt die Bestattungsart? Zuerst die Feuerpflicht (§ 30 Abs 2), dann der Fall
    des § 19 Abs 6 (nicht geregelt), dann die Verfügung der verstorbenen Person, zuletzt der Auftraggeber. -/
def massgeblich (b : Bestattungsart) : Massgeblich :=
  if b.gefahrKrankheit then .feuerpflicht
  else if b.magistratBestattung then .nichtGeregelt
  else match b.verfuegung with
    | some a => .verfuegung a
    | none => .auftraggeber b.auftraggeberWahl

/-- Ausgewiesen (Entfaltung der Definition). § 30 Abs 2: Bei einer Lebensgefahr für die Allgemeinheit ist es stets die Feuerbestattung, gleich was die verstorbene
    Person oder der Auftraggeber wollten. -/
theorem seuche_feuerpflicht (b : Bestattungsart) (h : b.gefahrKrankheit = true) : massgeblich b = .feuerpflicht := by
  simp [massgeblich, h]

/-- Ausgewiesen (Entfaltung der Definition). § 28 Abs 2 Satz 1: Ohne Seuche und außerhalb des § 19 Abs 6 gilt die Verfügung der verstorbenen Person, auch gegen den
    Auftraggeber. -/
theorem verfuegung_geht_vor (b : Bestattungsart) (a : Art) (h1 : b.gefahrKrankheit = false)
    (h2 : b.magistratBestattung = false) (h3 : b.verfuegung = some a) : massgeblich b = .verfuegung a := by
  simp [massgeblich, h1, h2, h3]

/-- § 28 Abs 2 Satz 2: Ohne Verfügung entscheidet der Auftraggeber, sofern keine Krankheitsgefahr (§ 30 Abs 2) und keine
    Bestattung durch den Magistrat vorliegt (Hypothesen `h1`, `h2`). -/
theorem auftraggeber_ohne_verfuegung (b : Bestattungsart) (h1 : b.gefahrKrankheit = false)
    (h2 : b.magistratBestattung = false) (h3 : b.verfuegung = none) :
    massgeblich b = .auftraggeber b.auftraggeberWahl := by
  simp [massgeblich, h1, h2, h3]

/-- § 28 Abs 3: Hat der Magistrat nach § 19 Abs 6 zu bestatten, gilt weder die Verfügung noch die Wahl eines
    Auftraggebers; das Gesetz sagt nicht, wer entscheidet (nicht Seuche vorausgesetzt). -/
theorem magistrat_nicht_geregelt (b : Bestattungsart) (h1 : b.gefahrKrankheit = false)
    (h2 : b.magistratBestattung = true) : massgeblich b = .nichtGeregelt := by
  simp [massgeblich, h1, h2]

/-- Nicht-Leerheit: Jeder Ausgang von `massgeblich` kommt vor. -/
theorem massgeblich_ausgaenge :
    massgeblich ⟨true, false, some .erdbestattung, .erdbestattung⟩ = .feuerpflicht ∧
    massgeblich ⟨false, true, none, .erdbestattung⟩ = .nichtGeregelt ∧
    massgeblich ⟨false, false, some .feuerbestattung, .erdbestattung⟩ = .verfuegung .feuerbestattung ∧
    massgeblich ⟨false, false, none, .erdbestattung⟩ = .auftraggeber .erdbestattung := by decide

/-- § 28 Abs 1 und 4: Eine Bestattung in einer Bestattungsanlage ist nur zulässig mit Todesbescheinigung und Nachweis der
    Beurkundung des Sterbefalls; Abs 4 nimmt die von der Totenbeschau ausgenommenen Leichen (§ 1 Abs 5) davon aus. -/
def bestattungVoraussetzungen (todesbescheinigung beurkundungNachgewiesen vonTotenbeschauAusgenommen : Bool) : Bool :=
  vonTotenbeschauAusgenommen || (todesbescheinigung && beurkundungNachgewiesen)

/-- § 28 Abs 1 und 4: Beide Nachweise sind nötig; die ausgenommene Leiche braucht keinen. -/
theorem bestattung_voraussetzungen_beispiele :
    bestattungVoraussetzungen true true false = true ∧ bestattungVoraussetzungen true false false = false ∧
    bestattungVoraussetzungen false true false = false ∧ bestattungVoraussetzungen false false true = true := by decide

/-! ## § 18: Enterdigung -/

/-- Der Weg zur Enterdigung einer Leiche aus einer Grabstelle (§ 18 Abs 1 und 2). -/
inductive Weg where
  /-- Abs 1: Der Todeszeitpunkt liegt weniger als ein halbes Jahr zurück: Bewilligung des Magistrats. -/
  | bewilligung
  /-- Abs 2: Der Todeszeitpunkt liegt mehr als ein halbes Jahr zurück: schriftliche Anzeige; zulässig, wenn der Magistrat
      nicht innerhalb von drei Tagen untersagt. -/
  | anzeige
  deriving DecidableEq, Repr

/-- § 18 Abs 1 bis 3: Welcher Weg gilt für eine Enterdigung am Tag `heute`, wenn der Tod am Tag `tod` eingetreten ist?
    Weniger als sechs Monate seit dem Tod: Bewilligung; mehr: Anzeige; an dem Tag, an dem die sechs Monate erreicht sind:
    `none` (hängt an der Uhrzeit). In einer aufgelassenen Bestattungsanlage (Abs 3): Anzeige, unter sechs Monaten `none`
    (Verhältnis zu Abs 1 nicht geregelt, siehe Lesarten), auch an dem Tag, an dem die sechs Monate erreicht sind, weil er
    noch „weniger als“ sein kann. Liegt `heute` vor dem Todestag (unmögliche Eingabe): `none`. -/
def enterdigungsweg (aufgelasseneAnlage : Bool) (tod heute : Datum) : Option Weg :=
  if Grundlagen.Datum.lt heute tod then none
  else if Grundlagen.Datum.lt heute (plusMonate tod 6) then
    if aufgelasseneAnlage then none else some .bewilligung
  else if Grundlagen.Datum.lt (plusMonate tod 6) heute then some .anzeige
  else none

/-- § 18 Abs 1: Am Tag vor Vollendung der sechs Monate: Bewilligung. -/
theorem enterdigungsweg_vorher :
    enterdigungsweg false ⟨2026, 6, 13⟩ ⟨2026, 12, 12⟩ = some .bewilligung := by decide

/-- § 18 Abs 2: Am Tag nach Vollendung der sechs Monate: Anzeige. -/
theorem enterdigungsweg_nachher :
    enterdigungsweg false ⟨2026, 6, 13⟩ ⟨2026, 12, 14⟩ = some .anzeige := by decide

/-- An dem Tag, an dem sechs Monate seit dem Todestag erreicht sind, entscheidet erst die Uhrzeit, ob der Tod „weniger als“
    oder „mehr als“ ein halbes Jahr zurückliegt; das Modell rechnet in Tagen und antwortet `none`. -/
theorem enterdigungsweg_genau_halbes_jahr :
    enterdigungsweg false ⟨2026, 6, 13⟩ ⟨2026, 12, 13⟩ = none := by decide

/-- § 18 Abs 3: In einer aufgelassenen Anlage gilt nach dem halben Jahr die Anzeige; bis zu dem Tag, an dem es erreicht ist,
    `none`. Ebenso `none` für eine Enterdigung vor dem Todestag. -/
theorem enterdigungsweg_aufgelassen :
    enterdigungsweg true ⟨2026, 6, 13⟩ ⟨2026, 12, 13⟩ = none ∧
    enterdigungsweg false ⟨2026, 6, 13⟩ ⟨2026, 6, 12⟩ = none ∧
    enterdigungsweg true ⟨2026, 6, 13⟩ ⟨2026, 12, 14⟩ = some .anzeige ∧
    enterdigungsweg true ⟨2026, 6, 13⟩ ⟨2026, 12, 12⟩ = none := by decide

/-- Der Stand einer angezeigten Enterdigung nach § 18 Abs 2 und 3. -/
inductive Stand where
  /-- Der Magistrat hat rechtzeitig untersagt: nicht zulässig. -/
  | untersagt
  /-- Die Frist von drei Tagen läuft noch, nichts untersagt: noch nicht zulässig. -/
  | fristLaeuft
  /-- Die Frist ist ohne rechtzeitige Untersagung abgelaufen: zulässig. -/
  | zulaessig
  /-- Das Ergebnis hängt davon ab, ob ein Ende der drei Tage an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag
      rückt (offene Lesart, siehe Kopf). -/
  | offen
  deriving DecidableEq, Repr

/-- § 18 Abs 2 Satz 3 und Abs 3 Satz 2: das rechnerische Ende der Frist „innerhalb von drei Tagen ab Einlangen der Anzeige und
    der vollständigen Unterlagen“; der Tag des Einlangens zählt nicht (Lesart, siehe Kopf). -/
def untersagungsfristRechnerisch (einlangen : Datum) : Datum := Datum.ofTag (einlangen.toTag + 3)

/-- Das Ende der drei Tage. Das Wr. LBG sagt nicht, ob ein Ende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag
    rückt (§ 33 Abs 2 AVG) oder nicht: Das Modell rechnet beide Enden (`Grundlagen.Fristende.Ende.aus`); fallen sie zusammen, steht
    das Ende fest, sonst ist es offen zwischen ihnen. -/
def untersagungsfristEnde (einlangen : Datum) : Grundlagen.Fristende.Ende :=
  let r := untersagungsfristRechnerisch einlangen
  Grundlagen.Fristende.Ende.aus r.toTag (Grundlagen.Fristende.fristendeAvg33 r).toTag

/-- § 18 Abs 2 Satz 3 und Abs 3 Satz 2: Die Enterdigung ist zulässig, wenn der Magistrat nicht „innerhalb von drei Tagen ab
    Einlangen der Anzeige und der vollständigen Unterlagen“ untersagt. `einlangen` ist der Tag, an dem Anzeige und vollständige
    Unterlagen vorliegen; `untersagtAm` der Tag einer Untersagung (`none`: keine); `heute` der Tag der Beurteilung (eine
    Untersagung nach `heute` zählt noch nicht). Rechtzeitig ist eine Untersagung bis zum Ende der drei Tage
    (`untersagungsfristEnde`); eine spätere hindert die Zulässigkeit nicht (Wortlaut: „nicht innerhalb von drei Tagen“). Hängt
    das Ergebnis an der offenen Verschiebung des Endes, ist es `offen`. -/
def angezeigteEnterdigung (einlangen : Datum) (untersagtAm : Option Datum) (heute : Datum) : Stand :=
  let e := untersagungsfristEnde einlangen
  match untersagtAm with
  | some u =>
    if u.toTag ≤ heute.toTag then
      match e.rechtzeitig u.toTag with
      | .ja => .untersagt
      | .nein => .zulaessig
      | .offen => .offen
    else if heute.toTag ≤ e.frueh then .fristLaeuft
    else if e.spaet < heute.toTag then .zulaessig
    else .offen
  | none =>
    if heute.toTag ≤ e.frueh then .fristLaeuft
    else if e.spaet < heute.toTag then .zulaessig
    else .offen

/-- § 18 Abs 2: Frist scharf, wenn das Ende auf einen Werktag fällt: Einlangen am Montag, 7. Dezember 2026; am Donnerstag,
    10. Dezember, läuft die Frist noch, am Freitag, 11. Dezember, ist die Enterdigung zulässig. -/
theorem enterdigung_frist_grenze :
    angezeigteEnterdigung ⟨2026, 12, 7⟩ none ⟨2026, 12, 10⟩ = .fristLaeuft ∧
    angezeigteEnterdigung ⟨2026, 12, 7⟩ none ⟨2026, 12, 11⟩ = .zulaessig := by decide

/-- § 18 Abs 2: Eine Untersagung am Donnerstag, 10. Dezember 2026 (dritter Tag) wirkt, am Freitag, 11. Dezember, nicht mehr. -/
theorem enterdigung_untersagung_grenze :
    angezeigteEnterdigung ⟨2026, 12, 7⟩ (some ⟨2026, 12, 10⟩) ⟨2026, 12, 20⟩ = .untersagt ∧
    angezeigteEnterdigung ⟨2026, 12, 7⟩ (some ⟨2026, 12, 11⟩) ⟨2026, 12, 20⟩ = .zulaessig := by decide

/-- Offene Lesart am Wochenende: Einlangen am Mittwoch, 9. Dezember 2026; das rechnerische Ende ist Samstag, 12. Dezember, mit
    Verschiebung Montag, 14. Dezember. Am Sonntag, 13. Dezember, ist ohne Untersagung offen, ob die Enterdigung schon zulässig ist,
    ebenso ob eine Untersagung am Montag, 14. Dezember, noch wirkt; am Dienstag, 15. Dezember, ist sie es nach beiden Lesarten. -/
theorem enterdigung_wochenende_offen :
    angezeigteEnterdigung ⟨2026, 12, 9⟩ none ⟨2026, 12, 13⟩ = .offen ∧
    angezeigteEnterdigung ⟨2026, 12, 9⟩ (some ⟨2026, 12, 14⟩) ⟨2026, 12, 20⟩ = .offen ∧
    angezeigteEnterdigung ⟨2026, 12, 9⟩ none ⟨2026, 12, 15⟩ = .zulaessig ∧
    angezeigteEnterdigung ⟨2026, 12, 9⟩ none ⟨2026, 12, 12⟩ = .fristLaeuft := by decide

/-- Eine Untersagung, die erst nach dem Tag der Beurteilung ergeht, zählt an diesem Tag noch nicht: Einlangen am 7. Dezember 2026,
    Untersagung am 10. Dezember; am 8. Dezember läuft die Frist noch. Ebenso bei einer späten Untersagung am 20. Dezember: am
    10. Dezember (letzter Tag) läuft die Frist, am 11. Dezember ist die Enterdigung zulässig. Bei Einlangen am 9. Dezember
    (Ende Samstag, 12., oder Montag, 14. Dezember) ist es am 14. Dezember offen, ohne und mit späterer Untersagung. -/
theorem enterdigung_spaetere_untersagung_zaehlt_noch_nicht :
    angezeigteEnterdigung ⟨2026, 12, 7⟩ (some ⟨2026, 12, 10⟩) ⟨2026, 12, 8⟩ = .fristLaeuft ∧
    angezeigteEnterdigung ⟨2026, 12, 7⟩ (some ⟨2026, 12, 20⟩) ⟨2026, 12, 10⟩ = .fristLaeuft ∧
    angezeigteEnterdigung ⟨2026, 12, 7⟩ (some ⟨2026, 12, 20⟩) ⟨2026, 12, 11⟩ = .zulaessig ∧
    angezeigteEnterdigung ⟨2026, 12, 9⟩ (some ⟨2026, 12, 20⟩) ⟨2026, 12, 14⟩ = .offen ∧
    angezeigteEnterdigung ⟨2026, 12, 9⟩ none ⟨2026, 12, 14⟩ = .offen := by decide

/-- Eine Untersagung bis zum rechnerischen Ende der drei Tage bleibt eine Untersagung, wie spät die Beurteilung auch ist (nach
    jeder Lesart zur Verschiebung). -/
theorem untersagung_bleibt (e u h : Datum) (hu : u.toTag ≤ (untersagungsfristRechnerisch e).toTag)
    (hh : u.toTag ≤ h.toTag) : angezeigteEnterdigung e (some u) h = .untersagt := by
  have hr : (untersagungsfristEnde e).rechtzeitig u.toTag = .ja := by
    simp only [untersagungsfristEnde, Grundlagen.Fristende.Ende.aus]
    split <;> simp [Grundlagen.Fristende.Ende.rechtzeitig, hu, ofBool]
  simp [angezeigteEnterdigung, hh, hr]

/-- **Beispiel (§ 19 Abs 6, Ende am Freitag):** Ausgestellt am Sonntag, 6. Dezember 2026: Die Frist endet am Freitag, 11. Dezember,
ohne Verschiebung. -/
example : fristEnde false ⟨2026, 12, 6⟩ = AVG.Fristen.Datum.toTag ⟨2026, 12, 11⟩ := by decide +kernel

/-- **Beispiel (§ 18 Abs 1, Enterdigung am Todestag):** Bewilligung. -/
example : enterdigungsweg false ⟨2026, 6, 13⟩ ⟨2026, 6, 13⟩ = some .bewilligung := by decide

end AustrianLawLean.WrLBG.Bestattung
