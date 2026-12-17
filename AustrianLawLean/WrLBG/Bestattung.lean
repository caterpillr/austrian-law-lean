import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Wertung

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
  Dasselbe gilt für die drei Tage des § 18 Abs 2 und 3 (kein Verschieben, das Gesetz nennt es dort nicht).
* **„Gesetzlicher Feiertag“** (§ 19 Abs 6) sind die Feiertage des § 7 ARG (`ARG.Feiertage.feiertage`): Karfreitag und der
  24. Dezember sind es nicht. Das Wr. LBG verweist nicht auf das ARG (*Lesart*).
* **„Nächster Werktag“** (§ 19 Abs 6 Satz 2): Ob der Samstag ein Werktag ist, sagt das Gesetz nicht, obwohl es ihn als
  Fristende ausdrücklich nennt. Das Modell hat dafür den Parameter `samstagWerktag`. Beide Lesarten unterscheiden sich nur,
  wenn das rechnerische Fristende auf einen Feiertag trifft, der unmittelbar vor einem Samstag liegt (Freitag), siehe
  `fristende_lesarten_weichen_ab`.
* **„In aufrechter Ehe gelebt hat“** (§ 19 Abs 5 Z 1, 2): Das Modell liest: Die Ehe oder eingetragene Partnerschaft
  bestand aufrecht (nicht geschieden, nicht aufgelöst); ein gemeinsamer Haushalt ist nicht verlangt (*Lesart*; wer so
  nicht verbunden war, ist nicht naher Angehöriger im Sinn der Z 1 und 2, `Verhaeltnis.sonstige`).
* **Kosten (§ 19 Abs 6 Satz 3):** „durch Dritte zu leisten“ und „in der Verlassenschaft ihre Deckung finden“ sind Beträge,
  die der Aufrufer angibt; das Modell rechnet nur den Rest (*Lesart*: beide Beträge werden zusammen abgezogen).
* **Krankheitsgefahr** (§ 30 Abs 2): `gefahrKrankheit` ist eine Tatsache der Eingabe; für die im Gesetz mit „jedenfalls“
  aufgezählten Krankheiten steht sie fest, für andere Krankheiten ist die Einschätzung nach dem Stand der Wissenschaft
  Sache dessen, der die Eingabe füllt (*Lesart*).
* **Halbes Jahr** (§ 18 Abs 1 und 2): sechs Monate (`Datum.plusMonate`, Klemmung am Monatsende). Das Gesetz sagt „weniger
  als“ (Bewilligung) und „mehr als“ (Anzeige); der Tag, an dem genau sechs Monate seit dem Tod erreicht sind, ist von
  keiner der beiden Formulierungen erfasst (*Lücke im Wortlaut*, siehe `enterdigungsweg_genau_halbes_jahr`); das Modell
  antwortet dort `none` und entscheidet nicht.

## Rechtsprechung

Abgefragt (ris.py, mit RIS-Gate): `judikatur "LeichenbestattungsG Wr. 2004"` bei Vwgh (18 Rechtssätze), Vfgh (0), Lvwg
(3); Suchworte „Leichen- und Bestattungsgesetz“ bei Justiz (0). Die Rechtssätze betreffen nur Privatbegräbnisstätten und
Bestattungsanlagen (siehe `WrLBG/Urne.lean`); zu §§ 18, 19, 27, 28 und 30 gibt es im RIS keine Rechtsprechung.

## Befunde

* **Nähe ist nicht gleich Nähe:** Lebensgefährten sind keine nahen Angehörigen des § 19 Abs 5, dürfen aber ein
  Grabstellenrecht nach § 27 Abs 3 übernommen bekommen (`lebensgefaehrte_unterschied`); Enkelkinder und Geschwister sind
  in beiden Kreisen (`enkelkind_in_beiden`).
* **Fünf Tage und der Feiertag:** Die Frist endet nie vor dem fünften Tag nach der Ausstellung (`fristende_ge_roh`) und
  fällt sie auf einen Werktag, bleibt es dabei (`fristende_werktag`). Beispiel: Ausgestellt am Montag, 14. Dezember
  2026, endet die Frist am Montag, 21. Dezember 2026 (`fristende_beispiel_wochenende`).
* **Die Stadt zahlt nur den Rest** (`stadt_kosten_hoechstens_gesamt`, `stadt_kosten_null_gdw`): Reichen Nachlass und
  Dritte aus, zahlt Wien nichts.
* **Letzter Wille vor Auftraggeber, Seuche vor beiden** (`seuche_feuerpflicht`, `verfuegung_geht_vor`,
  `auftraggeber_ohne_verfuegung`).
* **Lücke beim halben Jahr:** Für den Tag mit genau sechs Monaten Abstand regelt § 18 weder Bewilligung noch Anzeige
  (`enterdigungsweg_genau_halbes_jahr`).

## Nicht modelliert

* § 18 Abs 4 (Auflagen und Aufträge des Magistrats, Gesundheitsgefahr), die Versagung nach Abs 1 Satz 3 und das
  Untersagen nach Abs 2 Satz 4 (die Ausübung des Untersagungsrechts: Parameter `untersagtAm`).
* § 19 Abs 1 bis 3 (Bestattungspflicht für Gebeine, Körperteile; Ausnahmen; Bestattung nur in Anlagen), § 20 bis 24
  (Bestattungsanlagen), § 27 Abs 1, 2 und 4 (Rechtsnatur, Übergang von Todes wegen, Ende des Rechts), §§ 29 und 30 Abs 1, 4
  bis 7 (Durchführung; Abs 5 bis 7 siehe `WrLBG/Urne.lean`), §§ 31 bis 35 (Pflichten der Rechtsträger), Strafhöhe im
  Einzelfall.
* Wer im Einzelfall Verwandter in gerader Linie ist (Adoptiv- und Stiefverhältnisse).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 18, 19, 27, 28, 30 Abs 2 und 3 Wiener Leichen- und Bestattungsgesetz (fünf Tage mit Wochenend- und Feiertagsregel, Kosten der Stadt, Bestattungsart, Enterdigung, nahe Angehörige) | `fristende_ge_roh`, `fristende_lesarten_weichen_ab`, `stadt_kosten_null_gdw`, `seuche_feuerpflicht`, `verfuegung_geht_vor`, `enterdigungsweg_genau_halbes_jahr`, `lebensgefaehrte_unterschied`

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
    geht nur an den Kreis des Satzes 2. -/
def uebertragungMoeglich (alleinBerechtigt : Bool) (empfaenger : Verhaeltnis) : Bool :=
  alleinBerechtigt && uebertragungsempfaenger empfaenger

/-- Der Kreis der Lebensgefährten ist der Unterschied zwischen den beiden Kreisen: Lebensgefährten sind nicht nahe
    Angehörige (§ 19 Abs 5), aber mögliche Empfänger eines Grabstellenrechts (§ 27 Abs 3). -/
theorem lebensgefaehrte_unterschied :
    naherAngehoeriger .lebensgefaehrte = false ∧ uebertragungsempfaenger .lebensgefaehrte = true := by decide

/-- Enkelkinder und Geschwister gehören zu beiden Kreisen (Enkelkinder als Verwandte in gerader Linie und als genannte
    Empfänger, Geschwister als genannte Gruppe in beiden Bestimmungen). -/
theorem enkelkind_in_beiden :
    naherAngehoeriger .enkelkind = true ∧ uebertragungsempfaenger .enkelkind = true ∧
    naherAngehoeriger .geschwister = true ∧ uebertragungsempfaenger .geschwister = true := by decide

/-- Der andere Verwandte in gerader Linie (etwa eine Großmutter) ist naher Angehöriger, aber kein Empfänger nach § 27
    Abs 3 (der Wortlaut nennt nur Elternteil, Kind und Enkelkind). -/
theorem grossmutter_unterschied :
    naherAngehoeriger .andererVerwandterGeraderLinie = true ∧
    uebertragungsempfaenger .andererVerwandterGeraderLinie = false := by decide

/-- § 27 Abs 3 Satz 1: Wer nicht allein berechtigt ist, kann das Recht zu Lebzeiten an niemanden übertragen. -/
theorem uebertragung_nicht_allein (v : Verhaeltnis) : uebertragungMoeglich false v = false := by
  simp [uebertragungMoeglich]

/-- Beispiel zu § 27 Abs 3: Allein Berechtigte kann an die Lebensgefährtin, nicht an einen Freund übertragen. -/
theorem uebertragung_beispiele :
    uebertragungMoeglich true .lebensgefaehrte = true ∧ uebertragungMoeglich true .sonstige = false := by decide

/-! ## § 19 Abs 6: Frist von fünf Tagen und Eintritt der Stadt Wien -/

/-- Der Kalender des § 19 Abs 6 Satz 2: Samstag, Sonntag und die gesetzlichen Feiertage nach § 7 ARG des Jahres `j`
    und des Folgejahres (Lesart, siehe Kopf). Karfreitag und der 24. Dezember sind nicht darin. -/
def kalender (j : Nat) : Kalender where
  freieTage := ARG.Feiertage.feiertage j ++ ARG.Feiertage.feiertage (j + 1)
  keineFeiertage := []

/-- Werktag im Sinn von § 19 Abs 6 Satz 2: je nach Lesart Montag bis Freitag oder Montag bis Samstag, ohne gesetzliche
    Feiertage. -/
def werktag (k : Kalender) (samstagWerktag : Bool) (t : Tag) : Bool :=
  if samstagWerktag then werktagMoSa k t else werktagMoFr k t

/-- Der erste Werktag ab `t` (einschließlich); `n` ist nur die Obergrenze der Suche (Termination). -/
def ersterWerktag (k : Kalender) (samstagWerktag : Bool) : Nat → Tag → Tag
  | 0, t => t
  | n + 1, t => if werktag k samstagWerktag t then t else ersterWerktag k samstagWerktag n (t + 1)

/-- § 19 Abs 6 Satz 1 und 2: das Ende der Frist von fünf Tagen ab Ausstellung der Todesbescheinigung. Das rechnerische
    Ende ist der Tag der Ausstellung plus fünf Tage; fällt es auf einen Samstag, Sonntag oder gesetzlichen Feiertag, endet
    die Frist „am nächsten Werktag“, das ist der erste Werktag danach. -/
def fristEnde (k : Kalender) (samstagWerktag : Bool) (ausstellung : Datum) : Tag :=
  let roh := ausstellung.toTag + 5
  if frei k roh then ersterWerktag k samstagWerktag 14 (roh + 1) else roh

/-- § 19 Abs 6 Satz 1: Muss der Magistrat die Bestattung veranlassen? Wenn „nach Ablauf“ der Frist (am Tag nach dem
    Fristende oder später) niemand die Bestattung oder Urnenaufbewahrung veranlasst hat. -/
def magistratMussVeranlassen (k : Kalender) (samstagWerktag : Bool) (ausstellung heute : Datum)
    (jemandHatVeranlasst : Bool) : Bool :=
  !jemandHatVeranlasst && decide (fristEnde k samstagWerktag ausstellung < heute.toTag)

/-- Das Fristende liegt nie vor dem rechnerischen Ende (Ausstellung plus fünf Tage). -/
theorem fristende_ge_roh (k : Kalender) (b : Bool) (a : Datum) : a.toTag + 5 ≤ fristEnde k b a := by
  have h : ∀ n t, t ≤ ersterWerktag k b n t := by
    intro n
    induction n with
    | zero => intro t; simp [ersterWerktag]
    | succ n ih =>
      intro t
      simp only [ersterWerktag]
      split
      · exact Nat.le_refl _
      · exact Nat.le_trans (Nat.le_succ t) (ih (t + 1))
  simp only [fristEnde]
  split
  · exact Nat.le_trans (Nat.le_succ _) (h 14 _)
  · exact Nat.le_refl _

/-- Fällt das rechnerische Ende auf keinen freien Tag, ist es das Fristende. -/
theorem fristende_werktag (k : Kalender) (b : Bool) (a : Datum) (h : frei k (a.toTag + 5) = false) :
    fristEnde k b a = a.toTag + 5 := by
  simp [fristEnde, h]

/-- Beispiel: Ausgestellt am Montag, 14. Dezember 2026; fünf Tage später ist Samstag, 19. Dezember; die Frist endet am
    Montag, 21. Dezember 2026 (beide Lesarten zum Samstag). Am 21. Dezember muss der Magistrat noch nicht eintreten, am
    22. Dezember schon, wenn niemand etwas veranlasst hat. -/
theorem fristende_beispiel_wochenende :
    fristEnde (kalender 2026) false ⟨2026, 12, 14⟩ = Datum.toTag ⟨2026, 12, 21⟩ ∧
    fristEnde (kalender 2026) true ⟨2026, 12, 14⟩ = Datum.toTag ⟨2026, 12, 21⟩ ∧
    magistratMussVeranlassen (kalender 2026) false ⟨2026, 12, 14⟩ ⟨2026, 12, 21⟩ false = false ∧
    magistratMussVeranlassen (kalender 2026) false ⟨2026, 12, 14⟩ ⟨2026, 12, 22⟩ false = true := by decide

/-- Beispiel für ein Fristende an einem Werktag: Ausgestellt am Mittwoch, 2. Dezember 2026, endet die Frist am Montag,
    7. Dezember 2026 (kein Verschieben). -/
theorem fristende_beispiel_werktag :
    fristEnde (kalender 2026) false ⟨2026, 12, 2⟩ = Datum.toTag ⟨2026, 12, 7⟩ := by decide

/-- Beispiel mit Feiertag: Ausgestellt am Sonntag, 20. Dezember 2026, ist das rechnerische Ende Freitag, 25. Dezember
    (Weihnachten). Frei sind dann Freitag, Samstag, Sonntag (Stephanstag fällt auf Samstag 26.); das Ende ist Montag,
    28. Dezember 2026. -/
theorem fristende_beispiel_weihnachten :
    fristEnde (kalender 2026) false ⟨2026, 12, 20⟩ = Datum.toTag ⟨2026, 12, 28⟩ := by decide

/-- Die Lesarten zum Samstag weichen ab, wenn das rechnerische Ende auf einen Feiertag am Freitag fällt: Ausgestellt am
    Sonntag, 26. April 2026, ist das rechnerische Ende Freitag, 1. Mai 2026 (Staatsfeiertag). Ist der Samstag ein
    Werktag, endet die Frist am Samstag, 2. Mai; sonst am Montag, 4. Mai 2026. -/
theorem fristende_lesarten_weichen_ab :
    fristEnde (kalender 2026) true ⟨2026, 4, 26⟩ = Datum.toTag ⟨2026, 5, 2⟩ ∧
    fristEnde (kalender 2026) false ⟨2026, 4, 26⟩ = Datum.toTag ⟨2026, 5, 4⟩ := by decide

/-- § 19 Abs 6 Satz 3: Der Teil der Bestattungskosten (in Cent), den die Stadt Wien trägt: nur so weit, als die Kosten
    weder durch Dritte zu leisten noch in der Verlassenschaft gedeckt sind (Lesart: beide Beträge werden zusammen
    abgezogen). -/
def stadtKosten (gesamt dritte verlassenschaft : Nat) : Nat := gesamt - (dritte + verlassenschaft)

/-- Die Stadt trägt nie mehr als die Gesamtkosten. -/
theorem stadt_kosten_hoechstens_gesamt (g d v : Nat) : stadtKosten g d v ≤ g := by
  unfold stadtKosten; omega

/-- Die Stadt trägt nichts genau dann, wenn Dritte und Verlassenschaft zusammen die Kosten decken. -/
theorem stadt_kosten_null_gdw (g d v : Nat) : stadtKosten g d v = 0 ↔ g ≤ d + v := by
  unfold stadtKosten; omega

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

/-- § 30 Abs 2: Bei einer Lebensgefahr für die Allgemeinheit ist es stets die Feuerbestattung, gleich was die verstorbene
    Person oder der Auftraggeber wollten. -/
theorem seuche_feuerpflicht (b : Bestattungsart) (h : b.gefahrKrankheit = true) : massgeblich b = .feuerpflicht := by
  simp [massgeblich, h]

/-- § 28 Abs 2 Satz 1: Ohne Seuche und außerhalb des § 19 Abs 6 gilt die Verfügung der verstorbenen Person, auch gegen den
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

/-- § 18 Abs 1 und 2: Welcher Weg gilt für eine Enterdigung am Tag `heute`, wenn der Tod am Tag `tod` eingetreten ist?
    Weniger als sechs Monate seit dem Tod: Bewilligung; mehr als sechs Monate: Anzeige; genau sechs Monate: `none`
    (Wortlautlücke, siehe Lesarten). -/
def enterdigungsweg (tod heute : Datum) : Option Weg :=
  if Grundlagen.Datum.lt heute (plusMonate tod 6) then some .bewilligung
  else if Grundlagen.Datum.lt (plusMonate tod 6) heute then some .anzeige
  else none

/-- § 18 Abs 1: Am Tag vor Vollendung der sechs Monate: Bewilligung. -/
theorem enterdigungsweg_vorher :
    enterdigungsweg ⟨2026, 6, 13⟩ ⟨2026, 12, 12⟩ = some .bewilligung := by decide

/-- § 18 Abs 2: Am Tag nach Vollendung der sechs Monate: Anzeige. -/
theorem enterdigungsweg_nachher :
    enterdigungsweg ⟨2026, 6, 13⟩ ⟨2026, 12, 14⟩ = some .anzeige := by decide

/-- Wortlautlücke: Am Tag, an dem genau sechs Monate seit dem Tod erreicht sind, liegt der Todeszeitpunkt weder „weniger
    als“ noch „mehr als“ ein halbes Jahr zurück; § 18 regelt dafür weder Bewilligung noch Anzeige. -/
theorem enterdigungsweg_genau_halbes_jahr :
    enterdigungsweg ⟨2026, 6, 13⟩ ⟨2026, 12, 13⟩ = none := by decide

/-- Der Stand einer angezeigten Enterdigung nach § 18 Abs 2 und 3. -/
inductive Stand where
  /-- Der Magistrat hat rechtzeitig untersagt: nicht zulässig. -/
  | untersagt
  /-- Die Frist von drei Tagen läuft noch, nichts untersagt: noch nicht zulässig. -/
  | fristLaeuft
  /-- Die Frist ist ohne rechtzeitige Untersagung abgelaufen: zulässig. -/
  | zulaessig
  deriving DecidableEq, Repr

/-- § 18 Abs 2 Satz 3 und Abs 3 Satz 2: Die Enterdigung ist zulässig, wenn der Magistrat nicht „innerhalb von drei Tagen ab
    Einlangen der Anzeige und der vollständigen Unterlagen“ untersagt. `einlangen` ist der Tag, an dem Anzeige und
    vollständige Unterlagen vorliegen; `untersagtAm` der Tag einer Untersagung (`none`: keine). Eine spätere Untersagung
    hindert die Zulässigkeit nicht (Wortlaut: „nicht innerhalb von drei Tagen“); die Frist läuft bis `einlangen + 3`. -/
def angezeigteEnterdigung (einlangen : Tag) (untersagtAm : Option Tag) (heute : Tag) : Stand :=
  match untersagtAm with
  | some u => if u ≤ einlangen + 3 then .untersagt else if einlangen + 3 < heute then .zulaessig else .fristLaeuft
  | none => if einlangen + 3 < heute then .zulaessig else .fristLaeuft

/-- § 18 Abs 2: Frist scharf: am dritten Tag nach dem Einlangen läuft sie noch, am vierten ist die Enterdigung zulässig. -/
theorem enterdigung_frist_grenze :
    angezeigteEnterdigung 100 none 103 = .fristLaeuft ∧ angezeigteEnterdigung 100 none 104 = .zulaessig := by decide

/-- § 18 Abs 2: Eine Untersagung am dritten Tag wirkt, am vierten Tag nicht mehr. -/
theorem enterdigung_untersagung_grenze :
    angezeigteEnterdigung 100 (some 103) 110 = .untersagt ∧ angezeigteEnterdigung 100 (some 104) 110 = .zulaessig := by
  decide

/-- Nicht-Leerheit: Jeder Ausgang von `angezeigteEnterdigung` kommt vor. -/
theorem enterdigung_ausgaenge :
    angezeigteEnterdigung 100 (some 101) 102 = .untersagt ∧ angezeigteEnterdigung 100 none 101 = .fristLaeuft ∧
    angezeigteEnterdigung 100 none 200 = .zulaessig := by decide

/-- Eine rechtzeitige Untersagung bleibt eine Untersagung, wie spät es auch ist. -/
theorem untersagung_bleibt (e u h : Tag) (hu : u ≤ e + 3) : angezeigteEnterdigung e (some u) h = .untersagt := by
  simp [angezeigteEnterdigung, hu]

end AustrianLawLean.WrLBG.Bestattung
