import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wem gehört das Auto? Auskunft aus der Zulassungsevidenz (§§ 47 bis 47b KFG)

Fassung: RIS, Kraftfahrgesetz 1967 (Gesetzesnummer `10011384`), geltende Fassung am 27. Dezember 2026. § 47 (`NOR40279587`), § 47a (`NOR40204146`), § 47b (`NOR40180887`).

* **Private** erfahren Namen und Anschrift des Zulassungsbesitzers, wenn sie Kennzeichen, Motor- oder Fahrgestellnummer nennen und ein rechtliches Interesse glaubhaft machen. Darauf haben sie dann einen Anspruch.
* **Nach einem Unfall** geht die Auskunft über den Versicherer vor (§ 31a KHVG 1994).
* **Vertretung:** Berufsdetektive dürfen den Antrag nicht für andere stellen.
* **Löschung:** Personenbezogene Daten werden sieben Jahre nach dem Ende der Zulassung gelöscht, Abfrageprotokolle nach drei Jahren.
* **Andere EU-Staaten** bekommen die Daten nach § 47a Abs 3 nur für acht Arten von Verkehrsübertretungen.

## Rechtsprechung

Gesucht am 27. Dezember 2026 (Norm `KFG 1967 §47`, nur Rechtssätze): VwGH 40 Treffer, OGH 1, VfGH 1. Die Rechtssätze sind gelesen. Tragend (die Nummern L sind die der ECLI, die Dokumentnummern im RIS weichen bei diesen Entscheidungen ab):

* **VwGH Ra 2024/11/0150, 29. 4. 2025:** § 47 Abs 2a »begründet einen Rechtsanspruch auf Auskunft von Privatpersonen, sofern sie ein rechtliches Interesse glaubhaft machen können« (`ECLI:AT:VWGH:2025:RA2024110150.L02`). Neben Schadenersatz genügen auch »Rechte aus vertraglichen Vereinbarungen oder das Recht auf ungestörten Besitz«, wenn sie mit der Verwendung eines Kraftfahrzeugs zusammenhängen (`L04`). Der Antragsteller muss das Interesse konkret darlegen und von sich aus bescheinigen (`L08`). Eine Gewerbeberechtigung allein genügt nicht (`L05`).
* **VwGH 2007/11/0134, 21. 9. 2010** (`ECLI:AT:VWGH:2010:2007110134.X02`): Wer nur wissen will, wer gefahren ist, stellt noch keine ausreichende Beziehung zum Zulassungsbesitzer dar.
* **VwGH Ra 2025/11/0065, 28. 4. 2026** (`ECLI:AT:VWGH:2026:RA2025110065.L06` und `L09`): Der Antrag für andere ist Parteienvertretung. Berufsmäßig ist sie grundsätzlich Rechtsanwälten vorbehalten; das Sicherheitsgewerbe umfasst sie nicht. Ebenso VwGH Ra 2026/01/0089, 3. 8. 2026.
* **VwGH 91/11/0162, 17. 3. 1992** (`ECLI:AT:VWGH:1992:1991110162.X01`): Ohne Angabe des Kennzeichens ist der Antrag abzuweisen. Das galt vor der heutigen Fassung, die auch Motor- und Fahrgestellnummer nennt.
* **VfGH B 902/88, 7. 10. 1991** (`ECLI:AT:VFGH:1991:B902.1988`): keine Bedenken dagegen, dass man das Kennzeichen angeben muss.

## Zweifel

* **Andere Interessen** als Schadenersatz, Vertrag und Besitz sind `offen`. Ob die Glaubhaftmachung gelingt, »hängt von den Umständen des jeweiligen Einzelfalls ab« (VwGH Ra 2024/11/0150, `L09`).
* **Unentgeltliche Vertretung,** etwa durch Angehörige: `offen`. Die Rechtsprechung betrifft die berufsmäßige.
* **Fahrzeugdaten ohne Verwertungsnachweis:** Satz 4 nennt für sie keine Löschungsfrist. Das Ergebnis ist `offen`.
* **Vereinbarungen mit anderen Staaten** können den Abruf auch für andere Übertretungen erlauben (§ 47a Abs 7). Das Modell prüft nicht, welche es gibt.

## Nicht modelliert

* @nicht-modelliert 10011384/p47/abs1/satz1: Führung der örtlichen Evidenz.
* @nicht-modelliert 10011384/p47/abs1/satz2: Inhalt der Evidenz.
* @nicht-modelliert 10011384/p47/abs1/satz3: Daten aus dem Unternehmensregister.
* @nicht-modelliert 10011384/p47/abs1/satz5: Zugriff der Behörde auf die Evidenz der Versicherer.
* @nicht-modelliert 10011384/p47/abs1a/satz1: Daten für Finanz und Statistik.
* @nicht-modelliert 10011384/p47/abs1a/satz2: Übermittlung durch die Versicherer.
* @nicht-modelliert 10011384/p47/abs2: Auskünfte an Behörden.
* @nicht-modelliert 10011384/p47/abs3/satz1: Evidenz der Heeresfahrzeuge.
* @nicht-modelliert 10011384/p47/abs3/satz2: Auskunft über Lenker von Heeresfahrzeugen.
* @nicht-modelliert 10011384/p47/abs4/satz1: Zentrale Evidenz beim Innenminister.
* @nicht-modelliert 10011384/p47/abs4/satz2: Datenlieferung der Behörden.
* @nicht-modelliert 10011384/p47/abs4/satz3: Welche Behörden abfragen dürfen.
* @nicht-modelliert 10011384/p47/abs4/satz4: Behörden anderer Staaten; dazu § 47a.
* @nicht-modelliert 10011384/p47/abs4a/satz1: Zentrale Evidenz der Versicherer.
* @nicht-modelliert 10011384/p47/abs4a/satz2: Zugriff der Zulassungsstellen.
* @nicht-modelliert 10011384/p47/abs4a/satz3: Zugriff der Landeshauptleute.
* @nicht-modelliert 10011384/p47/abs4b/satz1: Deckungsevidenz.
* @nicht-modelliert 10011384/p47/abs4b/satz2: Ihr Inhalt.
* @nicht-modelliert 10011384/p47/abs4b/satz3: Reihenfolge mehrerer Bestätigungen.
* @nicht-modelliert 10011384/p47/abs4b/satz4: Abgelaufene Bestätigungen.
* @nicht-modelliert 10011384/p47/abs4b/satz5: Verweis auf das KHVG.
* @nicht-modelliert 10011384/p47/abs4b/satz6: Mitteilung des festgestellten Versicherers an die Behörde.
* @nicht-modelliert 10011384/p47/abs4b/satz7: Anzeige, wenn kein Versicherer haftet; die Aufhebung steht in `KFG.Zulassung`.
* @nicht-modelliert 10011384/p47/abs4c/satz3: Aufbewahrung der Einwilligung.
* @nicht-modelliert 10011384/p47/abs4c/satz4: Technische Sicherung.
* @nicht-modelliert 10011384/p47/abs4c/satz5: Protokoll der Abfragen.
* @nicht-modelliert 10011384/p47/abs4c/satz7: Kosten der Pannendienste.
* @nicht-modelliert 10011384/p47/abs4d/satz2: Technische Sicherung.
* @nicht-modelliert 10011384/p47/abs4d/satz3: Protokoll der Abfragen.
* @nicht-modelliert 10011384/p47/abs5: Dasselbe gilt für Probe- und Überstellungsfahrten.
* @nicht-modelliert 10011384/p47/abs6: Andere Bestimmungen über Daten bleiben unberührt.
* @nicht-modelliert 10011384/p47a/abs1/satz1: Kontaktstelle ist der Innenminister.
* @nicht-modelliert 10011384/p47a/abs1/satz2: Er ist dabei Auftragsverarbeiter.
* @nicht-modelliert 10011384/p47a/abs2/satz1: Abruf durch die Kontaktstellen anderer Staaten.
* @nicht-modelliert 10011384/p47a/abs2/satz2: Welche Daten sie bekommen.
* @nicht-modelliert 10011384/p47a/abs4: Der Zulassungsbesitzer kann erfragen, welche Daten wann an welchen Staat gingen.
* @nicht-modelliert 10011384/p47a/abs5/satz1: Protokoll der Abrufe.
* @nicht-modelliert 10011384/p47a/abs6/satz1: Bericht an die Kommission.
* @nicht-modelliert 10011384/p47a/abs6/satz2: Sein Inhalt.
* @nicht-modelliert 10011384/p47a/abs6/satz3: Folgemaßnahmen im Bericht.
* @nicht-modelliert 10011384/p47a/abs7/satz1: Kontaktstelle für vereinbarte Abrufe.
* @nicht-modelliert 10011384/p47a/abs7/satz2: Verfahren nach § 84.
* @nicht-modelliert 10011384/p47a/abs7/satz4: Vereinbart werden kann auch die Suche nach der Fahrzeugidentifizierungsnummer.
* @nicht-modelliert 10011384/p47a/abs8: Zusammenarbeit der Behörden.
* @nicht-modelliert 10011384/p47b/abs3/satz2: Protokoll der Abfragen.
* Die Auskunft über den Versicherer (§ 31a KHVG 1994) und die Lenkerauskunft (`KFG.Lenkerauskunft`).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 47 bis 47b KFG: Auskunft an Private, wem ein Auto gehört, Vertretung, Löschung der Daten, Abruf durch andere Staaten | `halterauskunft_beispiele`, `halterauskunft_braucht_interesse`, `detektiv_darf_nicht_vertreten`, `daten_sieben_jahre`

namespace AustrianLawLean.KFG.Zulassungsevidenz

open AustrianLawLean.Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)

/-! ### Auskunft an Private (§ 47 Abs 2a) -/

/-- Was in der Anfrage zum Fahrzeug steht. -/
inductive Angabe where
  | kennzeichen
  | motornummer
  | fahrgestellnummer
  /-- Nur Marke, Farbe, Standort oder Ähnliches. -/
  | nurBeschreibung
  deriving DecidableEq, Repr

/-- Warum jemand den Zulassungsbesitzer wissen will. -/
inductive Interesse where
  /-- Schadenersatz aus der Verwendung des Fahrzeugs. -/
  | schadenersatz
  /-- Ansprüche aus einem Vertrag, etwa über das Parken. -/
  | vertrag
  /-- Störung des Besitzes, etwa Parken auf fremdem Grund. -/
  | besitzstoerung
  /-- Nur die Person, die gefahren ist, soll gefunden werden; zum Zulassungsbesitzer selbst gibt es keine Beziehung. -/
  | nurLenkerGesucht
  /-- Nur eine Gewerbeberechtigung, etwa als Detektiv. -/
  | nurGewerbeberechtigung
  /-- Neugier oder ein bloß persönliches oder wirtschaftliches Interesse. -/
  | keinRechtliches
  /-- Ein anderes Interesse, das ein rechtliches sein kann. -/
  | anderes
  deriving DecidableEq, Repr

/-- Ist das ein rechtliches Interesse? -/
def rechtlich : Interesse → Wertung
  | .schadenersatz | .vertrag | .besitzstoerung => .ja
  | .nurLenkerGesucht | .nurGewerbeberechtigung | .keinRechtliches => .nein
  | .anderes => .offen

/-- Anfrage einer Privatperson oder Firma. -/
structure Anfrage where
  angabe : Angabe
  interesse : Interesse
  /-- Konkret dargelegt und mit Unterlagen bescheinigt, sodass die Behörde es für glaubhaft hält. -/
  glaubhaft : Bool
  /-- Die Auskunft über den Versicherer nach § 31a KHVG 1994 kommt in Betracht. -/
  versichererauskunftMoeglich : Bool
  deriving DecidableEq, Repr

/-- § 47 Abs 2a: Bekommt man Namen und Anschrift des Zulassungsbesitzers, soweit die Evidenz es technisch zulässt?
    * @key 10011384/p47/abs2a -/
def halterauskunft (a : Anfrage) : Wertung :=
  if a.angabe == .nurBeschreibung || a.versichererauskunftMoeglich || !a.glaubhaft then .nein else rechtlich a.interesse

/-- Wer den Antrag stellt. -/
inductive Antragsteller where
  | selbst
  | rechtsanwalt
  /-- Berufsdetektiv oder Sicherheitsgewerbe für einen Kunden. -/
  | detektivFuerKunden
  /-- Unentgeltliche Vertretung, etwa durch Angehörige. -/
  | unentgeltlich
  deriving DecidableEq, Repr

/-- Darf diese Person den Antrag stellen? (VwGH Ra 2025/11/0065) -/
def darfAntragStellen : Antragsteller → Wertung
  | .selbst | .rechtsanwalt => .ja
  | .detektivFuerKunden => .nein
  | .unentgeltlich => .offen

/-! ### Pannendienst und Feuerwehr (§ 47 Abs 4c und 4d) -/

/-- Wer Fahrzeugdaten über das Kennzeichen abfragt. -/
inductive Helfer where
  /-- `bundesweit`: ein bundesweit organisierter Pannenhilfsdienst. Andere nennt das Gesetz nicht. -/
  | pannendienst (bundesweit : Bool)
  | feuerwehr
  deriving DecidableEq, Repr

/-- § 47 Abs 4c und 4d: Darf der Helfer die Fahrzeugdaten abfragen? `konkreterFall`: Panne oder Einsatz; `zustimmung`: des Zulassungsbesitzers oder des Lenkers für ihn. Namen und Adresse bekommt er nie.
    * @key 10011384/p47/abs4c/satz1
    * @key 10011384/p47/abs4c/satz2
    * @key 10011384/p47/abs4d/satz1 -/
def fahrzeugdatenFuerHelfer (h : Helfer) (konkreterFall zustimmung : Bool) : Bool :=
  match h with
  | .pannendienst bundesweit => bundesweit && konkreterFall && zustimmung
  | .feuerwehr => konkreterFall

/-! ### Löschung (§ 47 Abs 1 Satz 4, Abs 4 Satz 5, § 47a Abs 5, § 47b Abs 3) -/

/-- Welche Daten gespeichert sind. -/
inductive Daten where
  | personenbezogen
  /-- Daten nur über das Fahrzeug; `verwertungsnachweis`: Ein Verwertungsnachweis wurde vorgelegt. -/
  | fahrzeug (verwertungsnachweis : Bool)
  /-- Protokoll einer Abfrage von Pannendienst, Feuerwehr oder über die Kontaktstelle (§ 47 Abs 4c und 4d, §§ 47a, 47b). -/
  | abfrageprotokoll
  /-- Protokoll über Änderungen, Abfragen und Übermittlungen der zentralen Evidenz (§ 47 Abs 4). -/
  | verarbeitungsprotokoll
  deriving DecidableEq, Repr

/-- Sind die Daten am Tag `heute` zu löschen? § 47 Abs 4 verlangt für sein Protokoll nur, es drei Jahre aufzubewahren; ob es danach zu löschen ist, sagt er nicht (`offen`). `beginn`: Tag der Abmeldung, der Aufhebung oder des Erlöschens der Zulassung, bei Protokollen der Tag der Abfrage.
    * @key 10011384/p47/abs1/satz4
    * @key 10011384/p47/abs4/satz5
    * @key 10011384/p47/abs4c/satz6
    * @key 10011384/p47/abs4d/satz4
    * @key 10011384/p47a/abs5/satz2
    * @key 10011384/p47b/abs3/satz3 -/
def zuLoeschen (d : Daten) (beginn heute : Datum) : Wertung :=
  let vorbei (jahre : Nat) : Bool := Datum.lt (beginn.plusJahre jahre) heute
  match d with
  | .personenbezogen | .fahrzeug true => if vorbei 7 then .ja else .nein
  | .fahrzeug false => if vorbei 7 then .offen else .nein
  | .abfrageprotokoll => if vorbei 3 then .ja else .nein
  | .verarbeitungsprotokoll => if vorbei 3 then .offen else .nein

/-! ### Andere Staaten (§§ 47a, 47b) -/

/-- Übertretungen des § 47a Abs 3. -/
inductive Delikt where
  | geschwindigkeit
  /-- Sicherheitsgurt oder Kindersicherung. -/
  | gurt
  | rotlicht
  | alkohol
  | suchtgift
  | sturzhelm
  | fahrstreifen
  | telefonieren
  /-- Jede andere Übertretung, etwa Falschparken oder eine nicht bezahlte Maut. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 47a Abs 3 und 7: Dürfen andere EU-Staaten zu einem österreichischen Kennzeichen den Zulassungsbesitzer abrufen? `vollstaendig`: mit dem vollständigen Kennzeichen; `strafverfahren`: zur Führung eines Verwaltungsstrafverfahrens. Für andere Übertretungen kommt es auf eine Vereinbarung an.
    * @key 10011384/p47a/abs3/satz1
    * @key 10011384/p47a/abs3/z1
    * @key 10011384/p47a/abs3/z2
    * @key 10011384/p47a/abs3/z3
    * @key 10011384/p47a/abs3/z4
    * @key 10011384/p47a/abs3/z5
    * @key 10011384/p47a/abs3/z6
    * @key 10011384/p47a/abs3/z7
    * @key 10011384/p47a/abs3/z8
    * @key 10011384/p47a/abs7/satz3 -/
def abrufDurchAnderenStaat (d : Delikt) (vollstaendig strafverfahren : Bool) : Wertung :=
  if !strafverfahren then .nein else if d == .anderes then .offen else if vollstaendig then .ja else .nein

/-- Worauf sich eine österreichische Behörde für einen Abruf im Ausland stützt. -/
inductive Grundlage where
  | unionsrecht
  | vereinbarung
  /-- Das Recht des anderen Staates; `ewr`: Mitglied der EU oder des EWR; `datenschutz`: Die Bedingungen der Richtlinie sind eingehalten. -/
  | rechtDesStaates (ewr datenschutz : Bool)
  | keine
  deriving DecidableEq, Repr

/-- § 47b: Darf eine österreichische Behörde den Halter eines ausländischen Fahrzeugs automatisch abrufen? `verfahren`: für ein Verwaltungs- oder Verwaltungsstrafverfahren; `vollstaendig`: mit vollständigem Kennzeichen oder vollständiger Fahrzeugidentifizierungsnummer.
    * @key 10011384/p47b/abs1
    * @key 10011384/p47b/abs2
    * @key 10011384/p47b/abs3/satz1 -/
def abrufImAusland (g : Grundlage) (verfahren vollstaendig : Bool) : Bool :=
  verfahren && vollstaendig && (match g with
    | .unionsrecht | .vereinbarung => true
    | .rechtDesStaates ewr datenschutz => ewr && datenschutz
    | .keine => false)

/-! ### Sätze -/

/-- Fremdes Auto auf dem eigenen Parkplatz, mit Fotos und Mietvertrag belegt. -/
def parkplatz : Anfrage := ⟨.kennzeichen, .besitzstoerung, true, false⟩

/-- **Wem gehört das Auto auf meinem Parkplatz?** Mit Kennzeichen und Belegen bekommt man Auskunft. Ohne Belege oder nur mit einer Beschreibung nicht. Geht es um einen Unfallschaden, für den man den Versicherer erfragen kann, auch nicht. -/
theorem halterauskunft_beispiele :
    halterauskunft parkplatz = .ja ∧ halterauskunft { parkplatz with glaubhaft := false } = .nein ∧ halterauskunft { parkplatz with angabe := .nurBeschreibung } = .nein ∧
    halterauskunft { parkplatz with angabe := .motornummer } = .ja ∧ halterauskunft { parkplatz with angabe := .fahrgestellnummer, interesse := .vertrag } = .ja ∧
    halterauskunft { parkplatz with interesse := .schadenersatz, versichererauskunftMoeglich := true } = .nein ∧ halterauskunft { parkplatz with interesse := .schadenersatz } = .ja := by decide

/-- **Neugier genügt nicht,** ebenso wenig die Suche nach dem Lenker oder ein Gewerbeschein. -/
theorem halterauskunft_ohne_interesse :
    halterauskunft { parkplatz with interesse := .nurLenkerGesucht } = .nein ∧ halterauskunft { parkplatz with interesse := .nurGewerbeberechtigung } = .nein ∧
    halterauskunft { parkplatz with interesse := .keinRechtliches } = .nein ∧ halterauskunft { parkplatz with interesse := .anderes } = .offen := by decide

/-- **Jede Auskunft** setzt ein glaubhaftes rechtliches Interesse voraus. -/
theorem halterauskunft_braucht_interesse (a : Anfrage) (h : halterauskunft a = .ja) : a.glaubhaft = true ∧ rechtlich a.interesse = .ja := by
  unfold halterauskunft at h
  split at h
  · cases h
  · rename_i hn
    simp only [Bool.or_eq_true, not_or, Bool.not_eq_true'] at hn
    exact ⟨by simpa using hn.2, h⟩

/-- **Detektive** dürfen den Antrag nicht für Kunden stellen, ein Rechtsanwalt schon. -/
theorem detektiv_darf_nicht_vertreten :
    darfAntragStellen .detektivFuerKunden = .nein ∧ darfAntragStellen .selbst = .ja ∧ darfAntragStellen .rechtsanwalt = .ja ∧ darfAntragStellen .unentgeltlich = .offen := by decide

/-- **Panne und Einsatz:** Der bundesweit organisierte Pannendienst braucht eine Zustimmung, die Feuerwehr nicht. -/
theorem helfer_abfrage :
    fahrzeugdatenFuerHelfer (.pannendienst false) true true = false ∧ fahrzeugdatenFuerHelfer (.pannendienst true) true true = true ∧ fahrzeugdatenFuerHelfer (.pannendienst true) true false = false ∧ fahrzeugdatenFuerHelfer (.pannendienst true) false true = false ∧
    fahrzeugdatenFuerHelfer .feuerwehr true false = true ∧ fahrzeugdatenFuerHelfer .feuerwehr false true = false := by decide

/-- **Sieben Jahre:** Abmeldung am 1. Februar 2027. Bis 1. Februar 2034 bleiben die Daten, danach sind Name und Adresse zu löschen. Reine Fahrzeugdaten nur sicher, wenn das Auto nachweislich verwertet wurde. -/
theorem daten_sieben_jahre :
    zuLoeschen .personenbezogen ⟨2027, 2, 1⟩ ⟨2034, 2, 1⟩ = .nein ∧ zuLoeschen .personenbezogen ⟨2027, 2, 1⟩ ⟨2034, 2, 2⟩ = .ja ∧ zuLoeschen (.fahrzeug true) ⟨2027, 2, 1⟩ ⟨2034, 2, 2⟩ = .ja ∧
    zuLoeschen (.fahrzeug false) ⟨2027, 2, 1⟩ ⟨2034, 2, 2⟩ = .offen ∧ zuLoeschen (.fahrzeug false) ⟨2027, 2, 1⟩ ⟨2034, 2, 1⟩ = .nein := by decide +kernel

/-- **Drei Jahre:** Abfrageprotokolle sind danach zu löschen. Für das Protokoll nach § 47 Abs 4 steht nur die Aufbewahrung fest. -/
theorem protokoll_drei_jahre :
    zuLoeschen .abfrageprotokoll ⟨2027, 2, 1⟩ ⟨2030, 2, 1⟩ = .nein ∧ zuLoeschen .abfrageprotokoll ⟨2027, 2, 1⟩ ⟨2030, 2, 2⟩ = .ja ∧
    zuLoeschen .verarbeitungsprotokoll ⟨2027, 2, 1⟩ ⟨2030, 2, 1⟩ = .nein ∧ zuLoeschen .verarbeitungsprotokoll ⟨2027, 2, 1⟩ ⟨2030, 2, 2⟩ = .offen := by decide +kernel

/-- **Strafe aus dem EU-Ausland:** Bei Rasen, Rotlicht oder Handy am Steuer bekommt der andere Staat Namen und Adresse. Bei anderen Übertretungen hängt es von einer Vereinbarung ab. -/
theorem abruf_acht_delikte :
    (∀ d : Delikt, d ≠ .anderes → abrufDurchAnderenStaat d true true = .ja) ∧ abrufDurchAnderenStaat .anderes true true = .offen ∧ abrufDurchAnderenStaat .anderes true false = .nein ∧
    abrufDurchAnderenStaat .geschwindigkeit false true = .nein ∧ abrufDurchAnderenStaat .geschwindigkeit true false = .nein := by
  refine ⟨?_, by decide, by decide, by decide, by decide⟩
  intro d h; cases d <;> first | rfl | exact absurd rfl h

/-- **Abruf im Ausland:** nur mit Rechtsgrundlage, für ein Verfahren und mit vollständigen Angaben. -/
theorem abruf_im_ausland :
    abrufImAusland .unionsrecht true true = true ∧ abrufImAusland .vereinbarung true true = true ∧ abrufImAusland (.rechtDesStaates true true) true true = true ∧ abrufImAusland (.rechtDesStaates false true) true true = false ∧
    abrufImAusland (.rechtDesStaates true false) true true = false ∧ abrufImAusland .keine true true = false ∧ abrufImAusland .unionsrecht false true = false ∧ abrufImAusland .unionsrecht true false = false := by decide

end AustrianLawLean.KFG.Zulassungsevidenz
