import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Darf die Polizei eine Amtshandlung filmen? (§§ 13a, 13b SPG)

Fassung: RIS, Sicherheitspolizeigesetz (Gesetzesnummer `10005792`), geltende Fassung am 26. Dezember 2026. § 13a (`NOR40263017`) und § 13b (`NOR40263030`) in Kraft ab 23. Juli 2024.

* **Filmen mit Bodycam:** Die Polizei darf offen filmen, wenn sie Befehl oder Zwang ausübt. Vorher muss sie es ankündigen.
* **Auswerten** darf sie die Aufnahme nur, um Straftaten während der Amtshandlung zu verfolgen und um zu prüfen, ob die Amtshandlung rechtmäßig war.
* **Löschen:** Nach sechs Monaten. Läuft wegen der Amtshandlung ein Rechtsschutzverfahren, erst danach.
* **Akten:** Unterlagen für Strafverfahren muss die Polizei getrennt von den anderen führen.

## Rechtsprechung

Gesucht in der Judikatur des OGH und des VwGH nach § 13a SPG. Zu § 13b wurde nicht gesucht.

* **VwGH Ra 2022/01/0002** (`ECLI:AT:VWGH:2023:RA2022010002.L16`): Gegen den Einsatz von »body worn cameras« und andere nach außen wirksame Dokumentation steht den Betroffenen »das Recht zur Erhebung einer Richtlinienbeschwerde gemäß § 89 SPG 1991 offen«.

## Befunde

* **Beschwerde rettet die Aufnahme** (`spg_bodycam_loeschen`): Wer die Aufnahme als Beweis braucht, sollte das Verfahren in den ersten sechs Monaten beginnen. Sonst muss sie gelöscht werden.
* **Beschwerdefrist ist kürzer** (`spg_bodycam_beschwerdefrist`): Eine Beschwerde nach § 88 SPG muss binnen sechs Wochen kommen. Wer diese Frist einhält, ist mit dem Verfahren auch rechtzeitig, damit die Aufnahme erhalten bleibt.
* **Heimlich filmen geht so nicht** (`spg_bodycam`): § 13a Abs 3 erlaubt nur den offenen, angekündigten Einsatz.
* **Freispruch im Akt** (`spg_akten`): Die Polizei muss Freisprüche, Einstellungen und Diversion in ihren Daten nachtragen.

## Auslegung

* **Beginn der sechs Monate:** Das Gesetz nennt ihn nicht ausdrücklich. Das Modell rechnet ab dem Tag der Aufnahme.
* **Wochenende:** Ob die Frist zum Löschen an einem Samstag, Sonntag oder Feiertag enden kann, spielt für die Pflicht selbst keine Rolle; das Modell verschiebt das Ende nicht.

## Zeitlicher Bereich

* Das Modell gibt die geltende Fassung wieder.

## Nicht modelliert

* @nicht-modelliert p13a/abs1/satz1, p13a/abs1/satz2: Allgemeine Erlaubnis zur elektronischen Dokumentation; die Fristen zum Löschen stehen in anderen Vorschriften.
* @nicht-modelliert p13a/abs2a/satz1, p13a/abs2a/satz2, p13a/abs2a/satz3: Liste der Daten zur Zuordnung von Akten und Aufgaben des Ministeriums dabei.
* @nicht-modelliert p13a/abs3/satz4: Sicherung der Aufnahmen gegen unbefugten Zugriff.
* @nicht-modelliert p13b: Elektronischer Verkehr zwischen Polizei, Gerichten und Staatsanwaltschaften.
* Bildaufnahmen zu anderen Zwecken, etwa an gefährlichen Orten oder bei Veranstaltungen (§ 54 SPG).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 13a, 13b SPG, VwGH Ra 2022/01/0002 | `spg_bodycam`, `spg_bodycam_auswerten`, `spg_bodycam_loeschen`, `spg_bodycam_beschwerdefrist`, `spg_akten`

namespace AustrianLawLean.SPG.Aufzeichnungen

open Grundlagen (Datum)
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)
open Grundlagen.Wertung.Wertung
open Grundlagen.WertungSchnittstelle

structure Einsatz where
  /-- Die Polizei übt Befehls- und Zwangsgewalt aus. -/
  befehlOderZwang : Bool
  offenGefilmt : Bool
  /-- Vor Beginn so angekündigt, dass es dem Betroffenen bekannt wird. -/
  angekuendigt : Bool
  /-- Der Eingriff in die Privatsphäre ist verhältnismäßig (§ 29). -/
  verhaeltnismaessig : Wertung
  /-- Ein anderes Gesetz bestimmt etwas anderes. -/
  sonderregel : Bool
  deriving DecidableEq, Repr

/-- § 13a Abs 3 Satz 1, 2 und 6: Darf die Polizei nach dieser Bestimmung filmen? Bei einer Sonderregel gilt diese; dann `offen`.
    * @key p13a/abs3/satz1
    * @key p13a/abs3/satz2
    * @key p13a/abs3/satz6 -/
def Einsatz.darfFilmen (e : Einsatz) : Wertung :=
  if e.sonderregel then offen else und (ofBool (e.befehlOderZwang && e.offenGefilmt && e.angekuendigt)) e.verhaeltnismaessig

/-- Wofür die Aufnahme angesehen werden soll. -/
inductive Zweck where
  /-- Eine Straftat, die während der Amtshandlung geschehen ist. -/
  | straftatWaehrendAmtshandlung
  | kontrolleDerAmtshandlung
  /-- Etwa eine frühere Straftat oder Schulung. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 13a Abs 3 Satz 3: Darf die Aufnahme dafür ausgewertet werden?
    * @key p13a/abs3/satz3 -/
def darfAuswerten (z : Zweck) : Bool := z != .anderer

/-- Rechtsschutzverfahren wegen der Amtshandlung. -/
inductive Verfahren where
  | keines
  | laeuft (beginn : Datum)
  | abgeschlossen (beginn ende : Datum)
  deriving DecidableEq, Repr

/-- Letzter Tag der sechs Monate. -/
def fristende (aufnahme : Datum) : Datum := plusMonate aufnahme 6

/-- § 13a Abs 3 Satz 5: Muss die Aufnahme an diesem Tag schon gelöscht werden? Ein Verfahren hilft nur, wenn es in den sechs Monaten begonnen hat.
    * @key p13a/abs3/satz5 -/
def mussLoeschen (aufnahme : Datum) (v : Verfahren) (tag : Datum) : Bool :=
  lt (fristende aufnahme) tag && match v with
  | .keines => true
  | .laeuft beginn => lt (fristende aufnahme) beginn
  | .abgeschlossen beginn ende => lt (fristende aufnahme) beginn || lt ende tag

/-- § 13a Abs 4: Protokolle über die Datenverarbeitung sind drei Jahre aufzubewahren und dann zu löschen.
    * @key p13a/abs4 -/
def protokollMussGeloeschtWerden (erstellt tag : Datum) : Bool := lt (plusJahre erstellt 3) tag

/-- Akten und Daten der Polizei aus einem Strafverfahren. -/
structure Akt where
  /-- Getrennt von den anderen Akten geführt. -/
  getrenntGefuehrt : Bool
  /-- Verarbeitet nach der Strafprozessordnung oder für sicherheitspolizeiliche Zwecke nach § 53 Abs 2. -/
  zulaessigerZweck : Bool
  /-- Das Verfahren endete mit Einstellung, Freispruch oder Diversion, und die Polizei wurde verständigt. -/
  verstaendigungErhalten : Bool
  nachgetragen : Bool
  /-- Der Akt selbst ist zu löschen. -/
  aktZuLoeschen : Bool
  /-- Die Daten zur Zuordnung des Akts (Abs 2a) sind gelöscht. -/
  zuordnungGeloescht : Bool
  deriving DecidableEq, Repr

/-- § 13a Abs 2, Abs 2a Satz 4: Sind die Akten ordnungsgemäß geführt?
    * @key p13a/abs2/satz1
    * @key p13a/abs2/satz2
    * @key p13a/abs2a/satz4 -/
def Akt.ordnungsgemaess (a : Akt) : Bool :=
  a.getrenntGefuehrt && a.zulaessigerZweck && (!a.verstaendigungErhalten || a.nachgetragen) && (!a.aktZuLoeschen || a.zuordnungGeloescht)

/-- Befund: Offen, angekündigt, bei Befehl oder Zwang und verhältnismäßig: nur dann darf gefilmt werden. -/
theorem spg_bodycam :
    let e : Einsatz := ⟨true, true, true, ja, false⟩
    e.darfFilmen = ja ∧ { e with angekuendigt := false }.darfFilmen = nein ∧ { e with offenGefilmt := false }.darfFilmen = nein ∧
    { e with befehlOderZwang := false }.darfFilmen = nein ∧ { e with verhaeltnismaessig := nein }.darfFilmen = nein ∧ { e with sonderregel := true }.darfFilmen = offen := by
  decide

/-- Straftat während der Amtshandlung und Kontrolle der Polizei sind erlaubte Zwecke, andere nicht. -/
theorem spg_bodycam_auswerten :
    darfAuswerten .straftatWaehrendAmtshandlung = true ∧ darfAuswerten .kontrolleDerAmtshandlung = true ∧ darfAuswerten .anderer = false := by
  decide

/-- Befund: Aufnahme vom 10. Jänner 2026: ab 11. Juli 2026 ist sie zu löschen. Ein Verfahren ab März erhält sie bis zu seinem Ende, ein Verfahren erst im August nicht mehr. -/
theorem spg_bodycam_loeschen :
    let a : Datum := ⟨2026, 1, 10⟩
    mussLoeschen a .keines ⟨2026, 7, 10⟩ = false ∧ mussLoeschen a .keines ⟨2026, 7, 11⟩ = true ∧ mussLoeschen a (.laeuft ⟨2026, 3, 1⟩) ⟨2026, 12, 1⟩ = false ∧
    mussLoeschen a (.laeuft ⟨2026, 7, 10⟩) ⟨2026, 12, 1⟩ = false ∧ mussLoeschen a (.laeuft ⟨2026, 8, 1⟩) ⟨2026, 12, 1⟩ = true ∧
    mussLoeschen a (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 11, 5⟩) ⟨2026, 11, 5⟩ = false ∧ mussLoeschen a (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 11, 5⟩) ⟨2026, 11, 6⟩ = true ∧
    mussLoeschen a (.abgeschlossen ⟨2026, 3, 1⟩ ⟨2026, 4, 5⟩) ⟨2026, 5, 1⟩ = false ∧ mussLoeschen a (.abgeschlossen ⟨2026, 8, 1⟩ ⟨2026, 12, 5⟩) ⟨2026, 12, 1⟩ = true ∧
    protokollMussGeloeschtWerden ⟨2026, 1, 10⟩ ⟨2029, 1, 10⟩ = false ∧ protokollMussGeloeschtWerden ⟨2026, 1, 10⟩ ⟨2029, 1, 11⟩ = true := by
  decide +kernel

/-- Befund: Wer binnen sechs Wochen (§ 88 Abs 4 SPG) Beschwerde erhebt, beginnt das Verfahren in den sechs Monaten; hier an Beispielen, auch über den Jahreswechsel und im Februar. -/
theorem spg_bodycam_beschwerdefrist :
    ∀ a ∈ [(⟨2026, 1, 10⟩ : Datum), ⟨2026, 8, 31⟩, ⟨2026, 11, 20⟩, ⟨2027, 2, 28⟩], lt (fristende a) (plusTage a 42) = false := by
  decide +kernel

/-- Befund: Getrennte Akten, erlaubter Zweck, nachgetragene Freisprüche und gelöschte Zuordnungsdaten: alles ist nötig. -/
theorem spg_akten :
    let a : Akt := ⟨true, true, true, true, true, true⟩
    a.ordnungsgemaess = true ∧ { a with nachgetragen := false }.ordnungsgemaess = false ∧ { a with nachgetragen := false, verstaendigungErhalten := false }.ordnungsgemaess = true ∧
    { a with getrenntGefuehrt := false }.ordnungsgemaess = false ∧ { a with zulaessigerZweck := false }.ordnungsgemaess = false ∧
    { a with zuordnungGeloescht := false }.ordnungsgemaess = false ∧ { a with zuordnungGeloescht := false, aktZuLoeschen := false }.ordnungsgemaess = true := by
  decide

end AustrianLawLean.SPG.Aufzeichnungen
