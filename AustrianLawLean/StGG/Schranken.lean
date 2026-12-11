import AustrianLawLean.EMRK.Eingriff
import AustrianLawLean.EMRK.Missbrauch
import AustrianLawLean.StGB.Ehre
import AustrianLawLean.StGB.Verhetzung
import AustrianLawLean.ABGB.Ehre
import AustrianLawLean.AngG.Entlassung
import AustrianLawLean.UWG.Geschaeftsgeheimnis
import AustrianLawLean.MedienG.Entschaedigung
import AustrianLawLean.BDG.Dienstpflichten

/-!
# Schranken der Meinungsfreiheit: Tabelle „Äußerung → Schranke“ (Art 10 EMRK, Art 13 StGG)

Fassung: RIS, geltende Fassung am 11. Dezember 2026, CC BY 4.0. Das Modul fasst die Module dieses Pakets zusammen und enthält keinen neuen Normtext außer den unten zitierten Wörtern.

Zitate:
* **Art 10 Abs 2 EMRK** (`NOR12016941`, voller Wortlaut in `EMRK.Eingriff`): Einschränkungen und Strafdrohungen, „wie sie in einer demokratischen Gesellschaft im Interesse der nationalen Sicherheit, der territorialen Unversehrtheit oder der öffentlichen Sicherheit, der Aufrechterhaltung der Ordnung und der Verbrechensverhütung, des Schutzes der Gesundheit und der Moral, des Schutzes des guten Rufes oder der Rechte anderer unentbehrlich sind, um die Verbreitung von vertraulichen Nachrichten zu verhindern oder das Ansehen und die Unparteilichkeit der Rechtsprechung zu gewährleisten“ (Katalog `EMRK.Eingriff.art10`).
* **§ 6 Abs 1 IFG** (`NOR40260540`, Wortlaut siehe `IFG.Geheimhaltung`): „Zu diesem Zweck sind alle in Betracht kommenden Interessen, einerseits an der Erteilung der Information, darunter insbesondere auch an der Ausübung der Meinungsäußerungsfreiheit, und andererseits an der Geheimhaltung der Information, gegeneinander abzuwägen.“
* **§ 46 BDG** (`BDG.Dienstpflichten`): Geheimhaltungspflicht der Beamtinnen und Beamten; die Meldung oder Hinweisgebung nach § 53a zweiter Satz BDG unterliegt nie der Geheimhaltung (`BDG.Dienstpflichten.hinweisgebung_nie_geheim`).
* Wörtlich zitiert und in den Köpfen der genannten Module nachzulesen: `StGB.Ehre` (§§ 111, 112, 114, 115, 117 StGB), `StGB.Verhetzung` (§ 283 StGB), `ABGB.Ehre` (§ 1330 ABGB), `AngG.Entlassung` (§ 27 Z 1 und 6 AngG), `UWG.Geschaeftsgeheimnis` (§§ 26b bis 26d UWG).

## Rechtsprechung

Gelesen am 11. 12. 2026 im RIS (Rechtssätze; die Entscheidungen selbst nicht):

* **OGH RS0075696:** Vorbehaltlich des Art 10 Abs 2 MRK finde die Freiheit der Meinungsäußerung „nicht nur auf "Informationen" oder "Ideen" Anwendung, die positiv aufgenommen oder als harmlos oder als indifferent angesehen werden, sondern auch auf solche, die verletzen, schockieren oder beunruhigen.“ „Art 10 MRK schützt nicht nur den Inhalt der geäußerten Ideen oder Informationen, sondern auch die Form, in der sie dargestellt werden.“ (Der Rechtssatz nennt EGMR 23. 9. 1991, Oberschlick gegen Österreich.)
* **OGH RS0115541:** „Die Grenzen zulässiger Kritik an Politikern in Ausübung ihres öffentlichen Amtes sind im Allgemeinen weiter gesteckt als bei Privatpersonen“; der Grundsatz gelte auch für „Privatpersonen und private Vereinigungen, sobald sie die politische Bühne … betreten“.
* **OGH RS0123667:** Die Presse müsse ihre Rolle als „public watchdog“ erfüllen können; „Für Einschränkungen politischer Äußerungen oder Diskussionen in Angelegenheiten des öffentlichen Interesses billigt der EGMR den Vertragsstaaten nur einen sehr engen Beurteilungsspielraum zu.“
* **OGH RS0075702, RS0075706, RS0114454** (siehe `StGB.Ehre`) und **RS0131087, RS0132087** (siehe `StGB.Verhetzung`): Wertungsexzess und formale Ehrenbeleidigung sind tatbildlich; Hetze verlangt mehr als beleidigende Äußerungen.
* **VfGH B20/02** (19. 6. 2002, Disziplinarstrafe gegen einen Rechtsanwalt): „… genießen unsachliche und erkennbar beleidigende Äußerungen nicht den Schutz der freien Meinungsäußerung, da, wie aus Art10 Abs2 EMRK hervorgeht, in einer demokratischen Gesellschaft ein dringendes soziales Bedürfnis besteht, das Ansehen der Rechtsprechung zu wahren.“
* **VfGH V183/2021** (19. 9. 2022) und **V20/2019** (26. 9. 2019, siehe `Praxisfaelle.Plakatierungsverbot`): Interessen des Ortsbild-, Natur- und Umweltschutzes seien „taugliche öffentliche Interessen, die Einschränkungen der Meinungsäußerungsfreiheit im Sinne des Art10 Abs2 EMRK rechtfertigen können“; eine weitreichende Einschränkung der Plakatierfreiheit ohne nachvollziehbare Abwägung ist rechtswidrig.
* Rechtsprechung des EGMR wird nur genannt, soweit sie im Wortlaut eines dieser Rechtssätze steht; sie ist nicht gelesen.

## Modell

* **Tabelle (`tabelle`):** Jede Art von Äußerung (`Aeusserungsart`: Ehrverletzung, Hassrede, Betriebsgeheimnis, Amtsverschwiegenheit) hat eine Zeile mit den einfachgesetzlichen Normen (`Norm`), den Zielen des Art 10 Abs 2 EMRK, denen die Schranke dient (`Zeile.ziele`), und den Ventilen, die das Gesetz selbst enthält (`Ventil`: Wahrheitsbeweis, guter Glaube, Rechtsausübung, Entrüstung, berechtigte Kritik, Meinungsfreiheit als Ausnahme, Aufdeckung, Hinweisgebung, Abwägung).
  **Die Zuordnung der Ziele zu den Zeilen ist eine Lesart des Modells**, kein Rechtssatz (ebenso, dass § 27 Z 1 AngG, Vertrauensunwürdigkeit, als Norm des Betriebsgeheimnisses in der Tabelle steht: Der Wortlaut der Z 1 nennt kein Betriebsgeheimnis); die Kataloge selbst stehen im Wortlaut (`tabelle_im_katalog`: jedes zugeordnete Ziel steht im Katalog des Art 10 Abs 2).
* **Eingriffsprüfung (`pruefeAeusserung`):** Die Schablone `EMRK.Eingriff.pruefe` mit `art10`; steht das genannte Ziel nicht in der Zeile der Äußerungsart, läuft die Schablone wie sonst; was sonst `gerechtfertigt` wäre, wird `offen` an der Stufe `ziel`, nie `gerechtfertigt` (`falsches_ziel_nie_gerechtfertigt`). Ein feststehender Mangel schlägt auch dann das Offen.
  Die Verhältnismäßigkeit bleibt die Wertung des Aufrufers (Voreinstellung `offen`).
* **Missbrauch (Art 17 EMRK):** `pruefeMitArt17` verbindet die Eingriffsprüfung mit der Vorprüfung nach `EMRK.Missbrauch`.
* **Anschluss an MedienG:** `medienGVorfall` übersetzt den Tatbestand der üblen Nachrede in den Vorfall nach `MedienG.Entschaedigung`; ein offener Tatbestand ergibt keinen Vorfall (`none`).
* **Zensur** (Art 13 Satz 2 StGG) ist keine Zeile der Tabelle, sondern eine verbotene Vorprüfung ohne Abwägung (`StGG.Meinung.gesamt`).

## Wertungen und Offen-Ausgang (AGENTS.md 3.2)

* Die Wertungen (Tatbestand, Verhältnismäßigkeit, Ziel) kommen aus den Modulen der Normen und aus dem `Sachverhalt` der Eingriffsprüfung; sie haben die Voreinstellung `offen`. Dieses Modul entscheidet keine.
* **Offen heißt nicht „zulässig“:** `pruefeAeusserung` liefert bei einem unpassenden Ziel höchstens `offen .ziel` (ein feststehender Mangel, ein ausgeschlossener Schutzbereich oder ein fehlender Eingriff gehen vor); `medienGVorfall` liefert bei offenem Tatbestand `none`, nie einen Vorfall mit `tatbestandHergestellt = false`.

## Befunde

* **Jede Zeile der Tabelle hat mindestens eine Norm und ein Ziel des Katalogs (`tabelle_vollstaendig`, `tabelle_im_katalog`).**
* **Nur Ehre und Betriebsgeheimnis tragen Ventile im Gesetz, Hassrede keines (`hassrede_ohne_ventil`):** Der Tatbestand der Verhetzung hat statt dessen die Merkmale Hassweckung und Menschenwürde (RS0132087, RS0131994); eine Wahrheits- oder Rechtfertigungsklausel kennt § 283 StGB nicht.
* **Das Ziel „wirtschaftliches Wohl“ steht nicht im Katalog des Art 10 Abs 2 (`wirtschaft_nicht_art10`):** Der Geheimhaltungsgrund Z 6 des § 46 BDG (erheblicher wirtschaftlicher oder finanzieller Schaden einer Gebietskörperschaft) hat daher kein eindeutiges Ziel in Art 10 Abs 2; ebenso Z 1 (integrations- und außenpolitische Gründe) und Z 5 (Vorbereitung einer Entscheidung):
  `bdgGrundZiel` liefert dafür `none` (`bdg_ohne_ziel`). Ob sie über „Rechte anderer“ oder „vertrauliche Nachrichten“ gedeckt werden können, ist offen.
* **Die Entlassung ist keine staatliche Schranke:** `AngG.Entlassung` steht in der Tabelle als Norm der Ehrverletzung, doch der Dienstgeber ist kein Staat; ob und wie Art 10 EMRK dort wirkt, ist hier nicht geprüft (siehe Nicht modelliert).

## Nicht modelliert

* Die Verhältnismäßigkeit selbst, die Gewichtung (öffentliches Interesse, Politiker, Presse) und die Rechtsprechung des EGMR im Einzelnen.
* Drittwirkung der Meinungsfreiheit im Privatrecht (Dienstverhältnis, § 1330 ABGB), die Zensur im Netz und Plattformrecht (Pflichten nach `ECG.Informationspflichten`).
* Weitere Schranken: Amtsverschwiegenheit der Gerichte, Datenschutz, Jugendschutz, Urheberrecht, Verbotsgesetz, Symbole-Gesetz.

## Spannungen

### Unsachliche und beleidigende Äußerungen: Schutz der Form gegen Ausschluss vom Schutz
**Art:** Gerichte

**Wortlaut:** Art 10 Abs 1 EMRK schützt die Freiheit der Meinungsäußerung ohne Einschränkung auf sachliche Äußerungen; Abs 2 lässt Einschränkungen unter den Voraussetzungen der gesetzlichen Grundlage, eines Ziels des Katalogs und der Notwendigkeit in einer demokratischen Gesellschaft zu.

**Rechtsprechung:** OGH RS0075696: Art 10 MRK schütze „nicht nur den Inhalt der geäußerten Ideen oder Informationen, sondern auch die Form, in der sie dargestellt werden“. VfGH B20/02, 2002: „unsachliche und erkennbar beleidigende Äußerungen“ genössen „nicht den Schutz der freien Meinungsäußerung“.

**Modell:** Das Modell führt beide nicht zusammen: Die Eingriffsprüfung (`pruefeAeusserung`) schließt keine Äußerung vom Schutzbereich aus, die Wertung `schutzbereich` hat der Aufrufer. Ob die Aussage des VfGH (Disziplinarrecht der Rechtsanwälte, Ansehen der Rechtsprechung) von der des OGH verschieden ist oder nur einen anderen Bereich betrifft, ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StGG.Schranken

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.EMRK.Eingriff

/-- Die Arten von Äußerungen der Tabelle. -/
inductive Aeusserungsart where
  /-- Ehrverletzende Äußerung (üble Nachrede, Beleidigung, Kreditschädigung). -/
  | ehrverletzung
  /-- Hassrede: Aufstacheln, Auffordern, Beschimpfen von Gruppen. -/
  | hassrede
  /-- Offenlegung von Betriebs- oder Geschäftsgeheimnissen. -/
  | betriebsgeheimnis
  /-- Weitergabe von Amtswissen durch Beamte (Amtsverschwiegenheit, Informationsfreiheit). -/
  | amtsverschwiegenheit
  deriving DecidableEq, Repr

/-- Die einfachgesetzlichen Normen der Zeilen. -/
inductive Norm where
  | stgb111
  | stgb115
  | stgb117Abs3
  | stgb283
  | abgb1330
  | medienG6
  | angG27Z6
  | angG27Z1
  | uwg26c
  | bdg46
  | ifg6
  deriving DecidableEq, Repr

/-- Ventile: Stellen, an denen das Gesetz selbst die Meinungsfreiheit oder einen Gegenwert berücksichtigt. -/
inductive Ventil where
  | wahrheitsbeweis
  | guterGlaube
  | rechtAusgeuebt
  | entruestung
  | berechtigteKritik
  | meinungsfreiheitAlsAusnahme
  | aufdeckung
  | hinweisgebung
  | abwaegungMitMeinungsfreiheit
  deriving DecidableEq, Repr

/-- Eine Zeile der Tabelle: Normen, Ziele des Art 10 Abs 2 EMRK (Lesart des Modells) und Ventile. -/
structure Zeile where
  art : Aeusserungsart
  normen : List Norm
  ziele : List Ziel
  ventile : List Ventil

/-- Die Tabelle „Äußerung → Schranke“. Die Zuordnung der Ziele ist eine Lesart (kein Rechtssatz gelesen). -/
def tabelle : List Zeile :=
  [ ⟨.ehrverletzung, [.stgb111, .stgb115, .abgb1330, .medienG6, .angG27Z6], [.gutenRufSchuetzen, .rechteAnderer],
      [.wahrheitsbeweis, .guterGlaube, .rechtAusgeuebt, .entruestung, .berechtigteKritik]⟩,
    ⟨.hassrede, [.stgb283, .stgb117Abs3], [.rechteAnderer, .aufrechterhaltungDerOrdnung, .verbrechensverhuetung], []⟩,
    ⟨.betriebsgeheimnis, [.uwg26c, .angG27Z1], [.vertraulicheNachrichten, .rechteAnderer],
      [.meinungsfreiheitAlsAusnahme, .aufdeckung]⟩,
    ⟨.amtsverschwiegenheit, [.bdg46, .ifg6], [.vertraulicheNachrichten, .nationaleSicherheit, .oeffentlicheSicherheit, .rechteAnderer],
      [.hinweisgebung, .abwaegungMitMeinungsfreiheit]⟩ ]

/-- Die Zeile einer Äußerungsart. -/
def zeile (a : Aeusserungsart) : Zeile :=
  match a with
  | .ehrverletzung => tabelle.getD 0 ⟨.ehrverletzung, [], [], []⟩
  | .hassrede => tabelle.getD 1 ⟨.hassrede, [], [], []⟩
  | .betriebsgeheimnis => tabelle.getD 2 ⟨.betriebsgeheimnis, [], [], []⟩
  | .amtsverschwiegenheit => tabelle.getD 3 ⟨.amtsverschwiegenheit, [], [], []⟩

/-- **Satz (Zeile gehört zur Art):** Jede Art findet ihre eigene Zeile. -/
theorem zeile_art (a : Aeusserungsart) : (zeile a).art = a := by
  cases a <;> rfl

/-- **Satz (Tabelle vollständig):** Jede Zeile hat mindestens eine Norm und ein Ziel; die Tabelle hat vier Zeilen (je Art eine Zeile liefert `zeile_art`; dass keine Art doppelt steht, ist nicht eigens bewiesen). -/
theorem tabelle_vollstaendig :
    (∀ a, (zeile a).normen ≠ [] ∧ (zeile a).ziele ≠ []) ∧ tabelle.length = 4 := by
  refine ⟨fun a => ?_, rfl⟩
  cases a <;> simp [zeile, tabelle]

/-- **Satz (Ziele im Katalog):** Jedes einer Zeile zugeordnete Ziel steht im Katalog des Art 10 Abs 2 EMRK. -/
theorem tabelle_im_katalog (a : Aeusserungsart) : ∀ z ∈ (zeile a).ziele, z ∈ art10.ziele := by
  cases a <;> intro z hz <;> simp [zeile, tabelle, art10] at hz ⊢ <;> rcases hz with rfl | rfl | rfl | rfl <;> simp

/-- **Satz (Hassrede ohne Ventil):** Die Zeile der Hassrede hat kein Ventil im Gesetz; die anderen Zeilen haben mindestens eines. -/
theorem hassrede_ohne_ventil :
    (zeile .hassrede).ventile = [] ∧ (zeile .ehrverletzung).ventile ≠ [] ∧ (zeile .betriebsgeheimnis).ventile ≠ [] ∧
    (zeile .amtsverschwiegenheit).ventile ≠ [] := by
  simp [zeile, tabelle]

/-- Die Eingriffsprüfung nach Art 10 für eine Art von Äußerung: Steht das genannte Ziel nicht in der Zeile der Art, läuft die Schablone
    wie sonst (Schutzbereich, Eingriff, feststehender Mangel), nur dass ein sonst „gerechtfertigt“ zu `offen .ziel` wird:
    die Zuordnung ist offen, nie gerechtfertigt. Ein feststehender Mangel (etwa `gesetzlicheGrundlage = nein`) schlägt auch hier das Offen. -/
def pruefeAeusserung (a : Aeusserungsart) (s : Sachverhalt Ziel) : Ergebnis :=
  match s.ziel with
  | none => pruefe art10 s
  | some z =>
    if z ∈ (zeile a).ziele then pruefe art10 s
    else
      match pruefe art10 s with
      | .gerechtfertigt => .offen .ziel
      | e => e

/-- **Satz (falsches Ziel nie gerechtfertigt):** Gehört das genannte Ziel nicht zur Zeile der Art, ist das Ergebnis nie `gerechtfertigt` (Setzung des Modells: die Zuordnung der Ziele ist eine Lesart, siehe oben). -/
theorem falsches_ziel_nie_gerechtfertigt (a : Aeusserungsart) (s : Sachverhalt Ziel) (z : Ziel) (hz : s.ziel = some z)
    (h : z ∉ (zeile a).ziele) : pruefeAeusserung a s ≠ .gerechtfertigt := by
  unfold pruefeAeusserung
  simp only [hz, h, ite_false]
  split <;> simp_all

/-- Die Prüfung mit der Vorprüfung nach Art 17 EMRK. -/
def pruefeMitArt17 (hinzielt : Wertung) (a : Aeusserungsart) (s : Sachverhalt Ziel) : EMRK.Missbrauch.Gesamt :=
  EMRK.Missbrauch.mitArt17 hinzielt (pruefeAeusserung a s)

/-- Beispielsachverhalt: Eingriff in eine ehrverletzende Äußerung, alle Stufen bejaht, Ziel guter Ruf. -/
def beispielEhre : Sachverhalt Ziel :=
  { schutzbereich := .ja, eingriff := true, gesetzlicheGrundlage := .ja, ziel := some .gutenRufSchuetzen, zielVerfolgt := .ja, verhaeltnismaessig := .ja }

/-- Die Ausgänge am Beispiel: passendes Ziel, unpassendes Ziel (Verbrechensverhütung bei Ehre), offene Abwägung, Missbrauch. -/
example :
    pruefeAeusserung .ehrverletzung beispielEhre = .gerechtfertigt ∧
    pruefeAeusserung .ehrverletzung { beispielEhre with ziel := some .verbrechensverhuetung } = .offen .ziel ∧
    pruefeAeusserung .ehrverletzung { beispielEhre with ziel := some .verbrechensverhuetung, gesetzlicheGrundlage := .nein } = .verletzt .keineGesetzlicheGrundlage ∧
    pruefeAeusserung .ehrverletzung { beispielEhre with ziel := some .verbrechensverhuetung, schutzbereich := .offen } = .offen .schutzbereich ∧
    pruefeAeusserung .ehrverletzung { beispielEhre with verhaeltnismaessig := .nein } = .verletzt .unverhaeltnismaessig ∧
    pruefeAeusserung .ehrverletzung { beispielEhre with verhaeltnismaessig := .offen } = .offen .verhaeltnismaessigkeit ∧
    pruefeMitArt17 .ja .hassrede beispielEhre = .keinKonventionsrecht ∧
    pruefeMitArt17 .nein .ehrverletzung beispielEhre = .eingriffspruefung .gerechtfertigt := by
  decide

/-- Der Geheimhaltungsgrund des § 46 BDG als Ziel des Art 10 Abs 2 EMRK, soweit er eine eindeutige Entsprechung hat (Lesart): nationale Sicherheit und Landesverteidigung
    entsprechen der nationalen Sicherheit, die öffentliche Ordnung und Sicherheit der öffentlichen Sicherheit, die Interessen eines anderen den Rechten anderer. Für integrations- und außenpolitische Gründe, die Vorbereitung einer Entscheidung und den wirtschaftlichen Schaden gibt es keine eindeutige Entsprechung (`none`). -/
def bdgGrundZiel : BDG.Dienstpflichten.Geheimhaltungsgrund → Option Ziel
  | .integrationAussenpolitik => none
  | .nationaleSicherheit => some .nationaleSicherheit
  | .landesverteidigung => some .nationaleSicherheit
  | .oeffentlicheOrdnung => some .oeffentlicheSicherheit
  | .entscheidungsvorbereitung => none
  | .wirtschaftlicherSchaden => none
  | .berechtigteInteressen => some .rechteAnderer

/-- **Satz (kein Ziel für die wirtschaftlichen Gründe):** Das wirtschaftliche Wohl steht nicht im Katalog des Art 10 Abs 2, und drei Gründe des § 46 BDG haben kein eindeutiges Ziel. -/
theorem wirtschaft_nicht_art10 : Ziel.wirtschaftlichesWohl ∉ art10.ziele := by
  simp [art10]

/-- **Satz (Gründe ohne Ziel):** Genau die Gründe Z 1, Z 5 und Z 6 haben keine eindeutige Entsprechung. -/
theorem bdg_ohne_ziel :
    bdgGrundZiel .integrationAussenpolitik = none ∧ bdgGrundZiel .entscheidungsvorbereitung = none ∧
    bdgGrundZiel .wirtschaftlicherSchaden = none ∧ bdgGrundZiel .nationaleSicherheit = some .nationaleSicherheit ∧
    bdgGrundZiel .oeffentlicheOrdnung = some .oeffentlicheSicherheit ∧ bdgGrundZiel .berechtigteInteressen = some .rechteAnderer := by
  decide

/-- Die Brücke zu `MedienG.Entschaedigung`: Aus dem Tatbestand der üblen Nachrede wird ein Vorfall, wenn der Tatbestand entschieden ist (`ja` oder `nein`); bei `offen` gibt es keinen Vorfall. -/
def medienGVorfall (s : StGB.Ehre.UebleNachrede) (hoechstpersoenlich : Bool) : Option MedienG.Entschaedigung.Vorfall :=
  (zuOption (StGB.Ehre.UebleNachrede.tatbestand s)).map fun b =>
    { delikt := .uebleNachrede, tatbestandHergestellt := b, hoechstpersoenlich := hoechstpersoenlich }

/-- **Satz (offen bleibt offen):** Ist der Tatbestand der üblen Nachrede offen, gibt es keinen Vorfall nach `MedienG.Entschaedigung`. -/
theorem medienG_offen_kein_vorfall (s : StGB.Ehre.UebleNachrede) (h : StGB.Ehre.UebleNachrede.tatbestand s = .offen)
    (hp : Bool) : medienGVorfall s hp = none := by
  simp [medienGVorfall, h, zuOption]

/-- Ein entschiedener Tatbestand ergibt einen Vorfall, dessen Merkmal `tatbestandHergestellt` dem Tatbestand entspricht. -/
example :
    (medienGVorfall StGB.Ehre.UebleNachrede.vollstaendig false).map (·.tatbestandHergestellt) = some true ∧
    (medienGVorfall { StGB.Ehre.UebleNachrede.vollstaendig with vorwurf := .nein } false).map (·.tatbestandHergestellt) = some false ∧
    medienGVorfall { StGB.Ehre.UebleNachrede.vollstaendig with vorwurf := .offen } false = none := by
  decide

end AustrianLawLean.StGG.Schranken
