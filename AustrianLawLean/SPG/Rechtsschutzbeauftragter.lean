import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Rechtsschutzbeauftragter: Wer kontrolliert die geheime Überwachung durch die Polizei? (§§ 91a bis 91d SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 27. Dezember 2026. § 91a (`NOR40271217`) und § 91d (`NOR40271218`) in Kraft ab 1. September 2025,
§ 91b (`NOR40271547`) in Kraft ab 30. September 2025, § 91c (`NOR40263027`) in Kraft ab 23. Juli 2024.

* **Wozu:** Von einer Observation oder verdeckten Ermittlung weiß der Betroffene nichts und kann sich nicht wehren. An seiner Stelle prüft der Rechtsschutzbeauftragte. Er ist an keine Weisung gebunden.
* **Meldung:** Die Polizei muss ihm jede Observation, verdeckte Ermittlung und verdeckte Aufnahme melden, ebenso Handyortungen und viele Anfragen bei Netzbetreibern.
* **Vor dem Start fragen** muss sie bei Kameras an öffentlichen Orten: Er hat drei Werktage Zeit, sich zu äußern.
* **Stellt er fest,** dass Rechte eines Ahnungslosen verletzt wurden, muss er ihn informieren oder, wenn das nicht geht, selbst Beschwerde bei der Datenschutzbehörde erheben.
* **Bestellt** wird er vom Bundespräsidenten für zehn Jahre, nur einmal.

## Rechtsprechung

Gesucht in der Judikatur des OGH, des VwGH und des VfGH nach §§ 91a, 91b, 91c und 91d SPG. Beim VfGH gab es nur zu § 91c einen Treffer; er betrifft die Kennzeichenerfassung (siehe `SPG.Kennzeichenerfassung`). Beim OGH und beim VwGH fand sich nichts, was diese Bestimmungen auslegt.

## Befunde

* **Bei Observationen genügt die Meldung** (`spg_rsb_meldung`): Eine Zustimmung des Rechtsschutzbeauftragten verlangt das SPG nicht.
* **Kameras an öffentlichen Plätzen dürfen erst nach drei Werktagen filmen** (`spg_rsb_start`), außer er äußert sich früher zustimmend. Samstage zählen nicht mit. Nach Ablauf der Frist hält nach dem Wortlaut auch eine ablehnende Äußerung den Einsatz nicht auf.
* **Kein Geheimnis vor ihm** (`spg_rsb_einsicht`), mit einer Ausnahme: Die Identität bestimmter Zeugen, die nach § 162 StPO geschützt sind, erfährt er nicht.
* **Seine Rechte sind besonders geschützt** (`spg_rsb_zweidrittel`): Der Nationalrat kann sie nur mit Zweidrittelmehrheit einschränken.
* **Wer im Dienst Richter, Staatsanwalt oder eingetragener Rechtsanwalt ist, kann es nicht werden** (`spg_rsb_bestellung`).

## Auslegung

* **In Kenntnis setzen:** Bei Observation und verdeckter Ermittlung nennt § 91c Abs 1 Satz 1 keinen Zeitpunkt, bei Handyortung und Netzbetreibern verlangt Satz 2 die Meldung ehestmöglich.
* **Ablehnende Äußerung vor Ablauf der Frist:** Das Gesetz verlangt eine »entsprechende« Äußerung. Ob damit nur eine zustimmende gemeint ist, sagt es nicht; das Modell antwortet `offen`.
* **Drei Werktage:** Das Modell zählt nur volle Werktage, die schon vergangen sind.
* **Zwei Drittel:** Gerechnet wird mit 183 Abgeordneten (§ 1 Abs 1 NRWO).

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder, in dieser Zusammensetzung seit 30. September 2025. Die Bestellung ohne Wiederbestellung gilt nur für Bestellungen nach dem Inkrafttreten von BGBl. I Nr. 148/2021 (§ 96 Abs 10), die Vertrauenswürdigkeitsprüfung nur für Bestellungen ab 30. September 2025 (§ 96 Abs 11). Für frühere Tage sind die Antworten nicht geprüft.

## Nicht modelliert

* @nicht-modelliert p91a/abs2/satz1, p91a/abs2/satz2, p91a/abs2/satz6: Zusammenarbeit mit den Stellvertretern und Geschäftsordnung.
* @nicht-modelliert p91b/abs1a/satz2: Verweis auf § 2a Abs 8 SNG.
* @nicht-modelliert p91b/abs3/satz1, p91b/abs3/satz2, p91b/abs3/satz3, p91b/abs3/satz4: Personal, Büro und Entschädigung.
* @nicht-modelliert p91d/abs3/satz2: Verweis auf § 43 Abs 4 DSG.
* @nicht-modelliert p91d/abs4/satz2: Der Minister muss den Bericht dem zuständigen Unterausschuss des Nationalrats auf Verlangen zugänglich machen.
* Die Kontrolle des Verfassungsschutzes nach dem Staatsschutz- und Nachrichtendienst-Gesetz (SNG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 91a, 91b, 91c, 91d SPG | `spg_rsb_bestellung`, `spg_rsb_ende`, `spg_rsb_zweidrittel`, `spg_rsb_meldung`, `spg_rsb_start`, `spg_rsb_einsicht`, `spg_rsb_verletzung`, `spg_rsb_bericht`

namespace AustrianLawLean.SPG.Rechtsschutzbeauftragter

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

/-! ## Wer es werden kann -/

/-- Jemand, der Rechtsschutzbeauftragter oder Stellvertreter werden soll. -/
structure Kandidat where
  /-- Besondere Kenntnisse und Erfahrungen bei Grund- und Freiheitsrechten. -/
  kenntnisse : Wertung
  /-- Volle Jahre in einem Beruf, für den man ein abgeschlossenes Jusstudium braucht. -/
  juristischeJahre : Nat
  /-- Richter oder Staatsanwalt im Dienststand oder eingetragener Rechtsanwalt. -/
  aktiverJurist : Bool
  /-- Sonst als Geschworener oder Schöffe ausgeschlossen oder nicht zu berufen. -/
  vomSchoeffenamtAusgeschlossen : Bool
  /-- War schon einmal bestellt. -/
  schonBestellt : Bool
  deriving DecidableEq, Repr

/-- § 91a Abs 2 Satz 4, § 91b Abs 1: Darf er bestellt werden?
    * @key p91a/abs2/satz4
    * @key p91b/abs1/satz1
    * @key p91b/abs1/satz2 -/
def Kandidat.darfBestelltWerden (k : Kandidat) : Wertung :=
  und k.kenntnisse (ofBool (decide (5 ≤ k.juristischeJahre) && !k.aktiverJurist && !k.vomSchoeffenamtAusgeschlossen && !k.schonBestellt))

/-- § 91b Abs 1a, § 96 Abs 11: Darf er die Tätigkeit beginnen oder fortsetzen, soweit es auf die Vertrauenswürdigkeitsprüfung ankommt? Die Prüfpflicht gilt erst für Bestellungen ab 30. September 2025, dem Inkrafttreten von BGBl. I Nr. 54/2025. `letztePruefung`: Tag der letzten Prüfung.
    * @key p91b/abs1a/satz1 -/
def pruefungAktuell (bestellt : Datum) (letztePruefung : Option Datum) (tag : Datum) : Bool := lt bestellt ⟨2025, 9, 30⟩ || match letztePruefung with
  | some d => le d tag && le tag (plusJahre d 5)
  | none => false

/-- § 91a Abs 2 Satz 5: Passt die Zusammensetzung? Mindestens ein Stellvertreter war zehn Jahre Richter oder Staatsanwalt und ist nicht ausgeschlossen. Eingabe: diese Jahre je zulässigem Stellvertreter.
    * @key p91a/abs2/satz5 -/
def besetzungPasst (jahreAlsRichterOderStaatsanwalt : List Nat) : Bool := jahreAlsRichterOderStaatsanwalt.any (10 ≤ ·)

/-- § 91a Abs 2 Satz 3: Bestellt für zehn Jahre. Der Tag, an dem sie enden.
    * @key p91a/abs2/satz3 -/
def zehnJahreEnde (bestellt : Datum) : Datum := plusJahre bestellt 10

/-- Was während der Funktion geschieht. -/
inductive Ereignis where
  | verzicht
  | tod
  /-- Ein Nachfolger ist wirksam bestellt. -/
  | neubestellung
  /-- Pflichten grob verletzt oder dauernd vernachlässigt. -/
  | grobePflichtverletzung
  /-- Er dürfte jetzt nicht mehr bestellt werden (Abs 1 oder 1a). -/
  | unvereinbar
  /-- Es bestehen Zweifel an der Unbefangenheit in einer bestimmten Sache. -/
  | befangenInSache
  deriving DecidableEq, Repr

inductive Folge where
  | bestellungErlischt
  /-- Der Bundespräsident kann ihn auf Vorschlag der Bundesregierung abberufen, nach Anhörung des Rechtsschutzbeauftragten und der Stellvertreter. -/
  | abberufungMoeglich
  /-- Er muss sich in dieser Sache enthalten. -/
  | enthaltung
  deriving DecidableEq, Repr

/-- § 91b Abs 2 und 2a: Was folgt daraus?
    * @key p91b/abs2/satz1
    * @key p91b/abs2/satz2
    * @key p91b/abs2a/satz1
    * @key p91b/abs2a/z1
    * @key p91b/abs2a/z2 -/
def Ereignis.folge : Ereignis → Folge
  | .verzicht | .tod | .neubestellung => .bestellungErlischt
  | .grobePflichtverletzung | .unvereinbar => .abberufungMoeglich
  | .befangenInSache => .enthaltung

/-- § 91a Abs 1: Bindet ihn eine Weisung? Nur außerhalb seiner Aufgaben auf dem Gebiet der Sicherheitspolizei sagt das SPG dazu nichts.
    * @key p91a/abs1 -/
def weisungBindet (inSeinenAufgaben : Bool) : Wertung := if inSeinenAufgaben then nein else offen

/-- § 91a Abs 3: Kann der Nationalrat seine Befugnisse einschränken? Die Hälfte der 183 Abgeordneten muss da sein, zwei Drittel der abgegebenen Stimmen müssen dafür sein. Unmögliche Zahlen (mehr Stimmen als Anwesende, mehr als 183 Anwesende) ergeben `false`.
    * @key p91a/abs3 -/
def einschraenkungBeschlossen (anwesend dafuer dagegen : Nat) : Bool := decide (dafuer + dagegen ≤ anwesend) && decide (anwesend ≤ 183) && decide (183 ≤ 2 * anwesend) && decide (2 * (dafuer + dagegen) ≤ 3 * dafuer) && decide (0 < dafuer)

/-! ## Wann ihn die Polizei einschalten muss -/

/-- Was die Polizei nach dem SPG tun will. -/
inductive Massnahme where
  /-- Observation, auch mit technischer Unterstützung (§ 54 Abs 2 und 2a). -/
  | observation
  /-- Verdeckte Ermittlung (§ 54 Abs 3 und 3a). -/
  | verdeckteErmittlung
  /-- Verdeckte Bild- oder Tonaufnahme (§ 54 Abs 4). -/
  | verdeckteAufnahme
  /-- Aufnahmen verarbeiten, die andere gemacht und übermittelt haben (§ 53 Abs 5 Satz 1). -/
  | fremdeAufnahmen
  /-- Auskunft von Netzbetreibern nach § 53 Abs 3a Z 2 bis 4 oder Abs 3b. -/
  | netzbetreiber
  /-- Information Betroffener über eine solche Auskunft (§ 53 Abs 3c). -/
  | informationBetroffener
  /-- Technische Mittel zur Handyortung (§ 53 Abs 3b). -/
  | handyortung
  /-- Kennzeichenerfassung an einem festen Ort (§ 54 Abs 4b), jeder weitere Einsatz. -/
  | kennzeichenStationaer
  /-- Offene Kameras an öffentlichen Orten (§ 54 Abs 6 bis 7a). -/
  | kameraOeffentlicherOrt
  /-- Datenverarbeitung nach § 53a Abs 2 und 6. -/
  | analysedatei
  /-- Erste Inbetriebnahme der Kennzeichenerfassung (§ 54 Abs 4b). -/
  | kennzeichenErstmals
  deriving DecidableEq, Repr

inductive Einbindung where
  /-- In Kenntnis setzen, mit den wesentlichen Gründen. -/
  | inKenntnis
  | ehestmoeglichInformieren
  /-- Er kann sich vorher äußern, binnen so vieler Werktage ohne Samstag. Vorher ist der Bundesminister zu verständigen. -/
  | vorherWerktage (n : Nat)
  /-- Ebenso, binnen so vieler Tage. -/
  | vorherTage (n : Nat)
  deriving DecidableEq, Repr

/-- § 91c Abs 1 bis 3: Wie muss die Polizei ihn einbinden?
    * @key p91c/abs1/satz1
    * @key p91c/abs1/satz2
    * @key p91c/abs2/satz1
    * @key p91c/abs2/satz2
    * @key p91c/abs3/satz1 -/
def Massnahme.einbindung : Massnahme → Einbindung
  | .observation | .verdeckteErmittlung | .verdeckteAufnahme | .fremdeAufnahmen => .inKenntnis
  | .netzbetreiber | .informationBetroffener | .handyortung | .kennzeichenStationaer => .ehestmoeglichInformieren
  | .kameraOeffentlicherOrt | .analysedatei => .vorherWerktage 3
  | .kennzeichenErstmals => .vorherTage 14

/-- § 91c Abs 1 Satz 3: Muss er die Meldung prüfen? Das ordnet das Gesetz für die Meldungen nach Abs 1 an. Zu den Fällen der Abs 2 und 3 schweigt der Satz; überwachen darf er sie nach § 91d Abs 2.
    * @key p91c/abs1/satz3 -/
def Massnahme.mussPruefen (m : Massnahme) : Wertung := match m.einbindung with
  | .inKenntnis | .ehestmoeglichInformieren => ja
  | _ => offen

/-- Was der Rechtsschutzbeauftragte bisher gesagt hat. -/
inductive Aeusserung where
  | keine
  | zustimmend
  | ablehnend
  deriving DecidableEq, Repr

/-- § 91c Abs 2 Satz 3, Abs 3 Satz 2: Darf die Polizei schon beginnen, soweit es auf seine Einbindung ankommt? `werktage`, `tage`: volle Werktage ohne Samstag und volle Tage seit der Gelegenheit zur Äußerung.
    * @key p91c/abs2/satz3
    * @key p91c/abs3/satz2 -/
def Massnahme.darfBeginnen (m : Massnahme) (a : Aeusserung) (werktage tage : Nat) : Wertung :=
  let vorFristende : Wertung := match a with
    | .keine => nein
    | .zustimmend => ja
    | .ablehnend => offen
  match m.einbindung with
  | .inKenntnis | .ehestmoeglichInformieren => ja
  | .vorherWerktage n => if n ≤ werktage then ja else vorFristende
  | .vorherTage n => if n ≤ tage then ja else vorFristende

/-! ## Was er darf und muss -/

/-- Was er von der Polizei verlangt. -/
inductive Verlangen where
  | einsichtInUnterlagen
  | kopien
  | auskunft
  /-- Auskunft über die Identität eines nach § 162 StPO geschützten Menschen. -/
  | geschuetzteIdentitaet
  /-- Räume betreten, in denen Aufnahmen aufbewahrt werden. -/
  | zutrittZuAufnahmen
  /-- Die Durchführung einer Maßnahme nach § 91c überwachen. -/
  | durchfuehrungUeberwachen
  /-- Prüfen, ob Daten richtiggestellt oder gelöscht wurden. -/
  | loeschungPruefen
  deriving DecidableEq, Repr

/-- § 91d Abs 1 und 2: Muss die Polizei das ermöglichen? Auf ein Amtsgeheimnis darf sie sich nicht berufen.
    * @key p91d/abs1/satz1
    * @key p91d/abs1/satz2
    * @key p91d/abs2/satz1
    * @key p91d/abs2/satz2 -/
def Verlangen.mussErfuelltWerden (v : Verlangen) (fuerSeineAufgabe : Bool) : Bool := fuerSeineAufgabe && v != .geschuetzteIdentitaet

inductive Pflicht where
  | betroffenenInformieren
  | beschwerdeAnDatenschutzbehoerde
  /-- § 91d Abs 3 ordnet nichts an. -/
  | keine
  deriving DecidableEq, Repr

/-- § 91d Abs 3 Satz 1: Was muss er tun, wenn die Polizei beim Verarbeiten von Daten Rechte verletzt hat? `weissDavon`: Der Betroffene weiß von der Verarbeitung. `informationMoeglich`: Es steht kein Grund nach § 43 Abs 4 DSG entgegen.
    * @key p91d/abs3/satz1 -/
def pflichtBeiVerletzung (verletzt weissDavon informationMoeglich : Bool) : Pflicht :=
  if verletzt && !weissDavon then (if informationMoeglich then .betroffenenInformieren else .beschwerdeAnDatenschutzbehoerde) else .keine

/-- § 91d Abs 4 Satz 1: Ist der Bericht über das Jahr `jahr` rechtzeitig beim Bundesminister? Gerechnet wird mit dem 31. März selbst; ob sich der Tag verschiebt, wenn er auf ein Wochenende fällt, sagt das Gesetz nicht.
    * @key p91d/abs4/satz1 -/
def berichtRechtzeitig (jahr : Nat) (erstattet : Datum) : Bool := le erstattet ⟨jahr + 1, 3, 31⟩

/-! ## Sätze -/

/-- Befund: Nötig sind Kenntnisse und fünf Jahre in einem juristischen Beruf. Wer im Dienst Richter ist oder schon einmal bestellt war, scheidet aus. Die Prüfung ist alle fünf Jahre zu wiederholen; wer vor dem 30. September 2025 bestellt wurde, braucht sie nicht. -/
theorem spg_rsb_bestellung :
    let k : Kandidat := ⟨ja, 5, false, false, false⟩
    k.darfBestelltWerden = ja ∧ { k with juristischeJahre := 4 }.darfBestelltWerden = nein ∧ { k with aktiverJurist := true }.darfBestelltWerden = nein ∧ { k with vomSchoeffenamtAusgeschlossen := true }.darfBestelltWerden = nein ∧
    { k with schonBestellt := true }.darfBestelltWerden = nein ∧ { k with kenntnisse := offen }.darfBestelltWerden = offen ∧
    pruefungAktuell ⟨2026, 1, 15⟩ (some ⟨2026, 1, 15⟩) ⟨2031, 1, 15⟩ = true ∧ pruefungAktuell ⟨2026, 1, 15⟩ (some ⟨2026, 1, 15⟩) ⟨2031, 1, 16⟩ = false ∧ pruefungAktuell ⟨2026, 1, 15⟩ (some ⟨2026, 1, 15⟩) ⟨2026, 1, 14⟩ = false ∧
    pruefungAktuell ⟨2025, 9, 30⟩ none ⟨2026, 1, 15⟩ = false ∧ pruefungAktuell ⟨2025, 9, 29⟩ none ⟨2026, 1, 15⟩ = true ∧
    besetzungPasst [0, 10] = true ∧ besetzungPasst [9, 0] = false ∧ besetzungPasst [] = false := by
  decide +kernel

/-- Die Funktion dauert zehn Jahre. Sie erlischt auch bei Verzicht, Tod oder Neubestellung; abberufen kann ihn der Bundespräsident nur aus schweren Gründen. -/
theorem spg_rsb_ende :
    zehnJahreEnde ⟨2026, 3, 1⟩ = ⟨2036, 3, 1⟩ ∧ Ereignis.verzicht.folge = .bestellungErlischt ∧ Ereignis.tod.folge = .bestellungErlischt ∧ Ereignis.neubestellung.folge = .bestellungErlischt ∧
    Ereignis.grobePflichtverletzung.folge = .abberufungMoeglich ∧ Ereignis.unvereinbar.folge = .abberufungMoeglich ∧ Ereignis.befangenInSache.folge = .enthaltung ∧ weisungBindet true = nein ∧ weisungBindet false = offen := by
  decide +kernel

/-- Befund: Ohne 92 anwesende Abgeordnete oder ohne zwei Drittel der Stimmen bleiben seine Rechte, wie sie sind. -/
theorem spg_rsb_zweidrittel :
    einschraenkungBeschlossen 92 60 30 = true ∧ einschraenkungBeschlossen 91 91 0 = false ∧ einschraenkungBeschlossen 183 121 62 = false ∧ einschraenkungBeschlossen 183 122 61 = true ∧ einschraenkungBeschlossen 183 0 0 = false ∧ einschraenkungBeschlossen 183 1 0 = true ∧
    einschraenkungBeschlossen 92 100 0 = false ∧ einschraenkungBeschlossen 92 80 20 = false ∧ einschraenkungBeschlossen 100 100 0 = true ∧ einschraenkungBeschlossen 184 184 0 = false := by
  decide

/-- Befund: Verdeckte Maßnahmen muss die Polizei melden, Handyortung und Netzbetreiber ehestmöglich. Bei Kameras an öffentlichen Orten hat er vorher drei Werktage. -/
theorem spg_rsb_meldung :
    Massnahme.observation.einbindung = .inKenntnis ∧ Massnahme.verdeckteErmittlung.einbindung = .inKenntnis ∧ Massnahme.verdeckteAufnahme.einbindung = .inKenntnis ∧ Massnahme.fremdeAufnahmen.einbindung = .inKenntnis ∧
    Massnahme.netzbetreiber.einbindung = .ehestmoeglichInformieren ∧ Massnahme.informationBetroffener.einbindung = .ehestmoeglichInformieren ∧ Massnahme.handyortung.einbindung = .ehestmoeglichInformieren ∧
    Massnahme.kennzeichenStationaer.einbindung = .ehestmoeglichInformieren ∧ Massnahme.kameraOeffentlicherOrt.einbindung = .vorherWerktage 3 ∧ Massnahme.analysedatei.einbindung = .vorherWerktage 3 ∧
    Massnahme.kennzeichenErstmals.einbindung = .vorherTage 14 ∧ Massnahme.observation.mussPruefen = ja ∧ Massnahme.handyortung.mussPruefen = ja ∧ Massnahme.kameraOeffentlicherOrt.mussPruefen = offen ∧ Massnahme.kennzeichenErstmals.mussPruefen = offen := by
  decide

/-- Befund: Eine Observation darf sofort beginnen. Eine Kamera am Platz erst, wenn er zustimmt oder drei Werktage vorbei sind, die erste Kennzeichenerfassung nach zwei Wochen. Lehnt er vorher ab, ist es bis dahin `offen`. -/
theorem spg_rsb_start :
    Massnahme.observation.darfBeginnen .keine 0 0 = ja ∧ Massnahme.handyortung.darfBeginnen .keine 0 0 = ja ∧ Massnahme.kameraOeffentlicherOrt.darfBeginnen .keine 2 4 = nein ∧ Massnahme.kameraOeffentlicherOrt.darfBeginnen .keine 3 3 = ja ∧
    Massnahme.kameraOeffentlicherOrt.darfBeginnen .zustimmend 0 0 = ja ∧ Massnahme.kameraOeffentlicherOrt.darfBeginnen .ablehnend 2 4 = offen ∧ Massnahme.kameraOeffentlicherOrt.darfBeginnen .ablehnend 3 5 = ja ∧
    Massnahme.kennzeichenErstmals.darfBeginnen .keine 9 13 = nein ∧ Massnahme.kennzeichenErstmals.darfBeginnen .keine 9 14 = ja ∧ Massnahme.kennzeichenErstmals.darfBeginnen .zustimmend 0 1 = ja ∧ Massnahme.kennzeichenErstmals.darfBeginnen .ablehnend 9 13 = offen := by
  decide

/-- Befund: Er bekommt alles, was er für seine Aufgabe braucht, außer der geschützten Identität eines Zeugen. -/
theorem spg_rsb_einsicht :
    ([.einsichtInUnterlagen, .kopien, .auskunft, .zutrittZuAufnahmen, .durchfuehrungUeberwachen, .loeschungPruefen] : List Verlangen).all (·.mussErfuelltWerden true) = true ∧
    Verlangen.geschuetzteIdentitaet.mussErfuelltWerden true = false ∧ Verlangen.kopien.mussErfuelltWerden false = false := by
  decide

/-- Sind Rechte eines Ahnungslosen verletzt, informiert er ihn. Geht das nicht, erhebt er selbst Beschwerde. -/
theorem spg_rsb_verletzung :
    pflichtBeiVerletzung true false true = .betroffenenInformieren ∧ pflichtBeiVerletzung true false false = .beschwerdeAnDatenschutzbehoerde ∧ pflichtBeiVerletzung true true true = .keine ∧ pflichtBeiVerletzung false false true = .keine := by
  decide

/-- Der Bericht über 2026 ist bis 31. März 2027 fällig. -/
theorem spg_rsb_bericht :
    berichtRechtzeitig 2026 ⟨2027, 3, 31⟩ = true ∧ berichtRechtzeitig 2026 ⟨2027, 4, 1⟩ = false := by
  decide

end AustrianLawLean.SPG.Rechtsschutzbeauftragter
