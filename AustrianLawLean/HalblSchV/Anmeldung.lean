import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Halbleiterschutz-Verordnung: Anmeldung, Unterlagen und Geheimnisse (§§ 1 bis 4 HlSchV)

Die Halbleiterschutz-Verordnung (Gesetzesnummer 10002875; im RIS „HlSchV“) regelt, was die Anmeldung einer
Topographie nach § 9 Abs 3 des Halbleiterschutzgesetzes (HlSchG, Gesetzesnummer 10002876; Modul `HalblSchG/Schutzbeginn`)
enthalten und wie sie eingebracht sein muss. Das Modul prüft die Erfordernisse der Anmeldung und sagt, wann nach § 10 Abs 1
HlSchG ohne weitere Prüfung eingetragen wird. Die Gebühr und die Folgen eines Mangels (Mängelbehebung, Zurückweisung)
sind nicht Teil dieser Verordnung und nicht gelesen.

Fassung: RIS, Dokumentnummern je Paragraph in Kraft am 29. Dezember 2026: § 1 `NOR12034576`, § 2 `NOR12038775` (seit 21. August 1996),
§ 3 `NOR12034578`, § 4 `NOR12034579`, § 5 `NOR12034580`, § 6 `NOR12038776` (seit 22. August 1996). Die Fassung von § 9 HlSchG (`NOR40059593`,
mit § 10 `NOR40059594`), auf die § 2 verweist, gilt seit 1. Juli 2005; frühere Fassungen sind nicht mit dem Modell abgeglichen.

Zitat (Wortlaut in Kraft):
* **§ 1 HlSchV:** der Antrag auf Eintragung „muß … getrennt von den Unterlagen zur Identifizierung oder Veranschaulichung der Topographie“ eingebracht werden.
* **§ 2 Abs 1 Z 1 HlSchV:** „den Namen und die Anschrift des Anmelders sowie gegebenenfalls seines Vertreters“.
* **§ 2 Abs 3 HlSchV:** „Das Datum des Tages der ersten nicht nur vertraulichen Verwertung der Topographie, wenn dieser Tag vor der Anmeldung liegt“, „ist anzugeben“.
* **§ 3 Abs 1 HlSchV:** „Zur Identifizierung oder Veranschaulichung der Topographie sind folgende Unterlagen einzureichen“, Z 1 bis 3 mit „oder“ verbunden.
* **§ 10 Abs 1 HlSchG:** „Entspricht die Anmeldung den Anforderungen des § 9 und der darauf gestützten Verordnung und wurde die Antragsgebühr gezahlt, so ist das Halbleiterschutzrecht ohne weitere Prüfung in das vom Patentamt geführte Halbleiterschutzregister einzutragen.“

Lesarten (nicht im Wortlaut entschieden):
* **Fassung am Tag der Anmeldung.** Gilt die Fassung, die am Tag der Anmeldung in Kraft war, oder die am Tag der Eintragung? Das Modul nimmt den Tag der Anmeldung. Vor dem 21. August 1996 (§ 2) und vor dem 1. Juli 2005 (§ 9 HlSchG) ist die Prüfung der Anforderungen `offen`, auch bei feststehenden Mängeln, weil die früheren Wortlaute nicht mit dem Modell abgeglichen sind.
* **„oder“ in § 3 Abs 1.** Die Lesart ist, dass eine der drei Arten von Unterlagen genügt (Zeichnungen oder Fotos von Layouts, von Masken oder von Schichten). § 9 Abs 2 Z 2 HlSchG läßt „Unterlagen … oder eine Kombination davon“ zu, was dazu passt.
* **Pflichten ohne Folge in der Verordnung.** §§ 1 und 4 Abs 1 HlSchV sagen „muß“ bzw. „sind … einzureichen“, ohne eine Folge zu nennen. Das Modul liest sie als Anforderungen des § 9 „und der darauf gestützten Verordnung“ im Sinn des § 10 Abs 1 HlSchG: Fehlt die Trennung, ist die Eintragung ohne weitere Prüfung nicht gesichert. Ob ein solcher Mangel eine Mängelbehebung oder eine Zurückweisung auslöst, steht nicht hier (HlSchG nicht weiter gelesen): das Modell sagt deshalb nur ‚nicht ohne weitere Prüfung‘, nie ‚zurückzuweisen‘.
* **Verwertung vor der Anmeldung.** Ob es eine erste nicht nur vertrauliche Verwertung vor der Anmeldung gab, ist eine Tatfrage: sie ist die Eingabe `verwertungVorAnmeldung` (ohne Voreinstellung; unbekannt ist `offen`).
* **Zweitexemplar (§ 4 Abs 1 Satz 2).** Ob Original und Zweitexemplar die getrennte Einreichung des Satzes 1 ersetzen, sagt „können auch“ nicht: ohne Trennung, aber mit Zweitexemplar, ist das Ergebnis `offen`.
* **Herleitung nach § 3 Abs 3 HlSchG.** Die Angaben des § 2 Abs 4 gelten nur, wenn sich der Anspruch aus dieser Vorschrift ergibt (Eingabe `herleitung`).

Rechtsprechung: Abfragen am 29. Dezember 2026 (Titel ‚Halbleiterschutz-Verordnung‘, mit Text und nur Rechtssätze, in Justiz, Vwgh, Vfgh, Lvwg; „HlSchV § 2“ und „HlSchV § 3“ in denselben Gerichten) ohne Treffer. Zu § 4 wurde kein eigener Suchbegriff abgefragt; der Titel deckt ihn ab.

## Geltungsbeginn

Die Prüfung gilt für eine Anmeldung ab dem 21. August 1996 und, wegen § 9 HlSchG, ab dem 1. Juli 2005 (`fassungErfasst`).
Davor gibt `anforderungenFassung` `offen`, auch wenn alle Angaben vorliegen. Das Inkrafttreten der Verordnung am 1. Oktober 1988
(§ 6 Abs 1) liegt vor beiden Daten und wird nicht gerechnet.

## Befunde

* Eine Anmeldung ohne Name oder Anschrift des Anmelders ist für § 2 nicht vollständig, auch wenn alle anderen Angaben stimmen
  (`halbl_fehlender_name_nein`).
* Hat die Anmeldung eine Herleitung nach § 3 Abs 3 HlSchG, fehlt aber die ausschließliche Zustimmung zur Verwertung im EWR,
  ist das Ergebnis nein (Beispiel `mitHerleitung false`).
* Vor dem Stichtag ist die Prüfung der Anforderungen `offen` (`halbl_vor_stichtag_offen`). Fehlt Schriftform, Berechtigung oder Gebühr,
  gibt es trotzdem keine Eintragung ohne weitere Prüfung.
* Eine Eintragung ohne weitere Prüfung nach § 10 Abs 1 HlSchG gibt es ohne Antragsgebühr nie (`halbl_ohne_gebuehr_nie_ja`).

## Nicht modelliert

* Die Inhalte des Halbleiterschutzregisters und seine Eintragung (§ 5 Abs 1), das Kopierverbot bei der Einsicht und die
  Auszüge ohne Unterlagen (§ 5 Abs 2 und 3): Regeln zum Register, keine Anforderungen der Anmeldung; nicht modelliert.
* Verschluss, Übermittlung an die Nichtigkeitsabteilung oder das Gericht und Akteneinsicht nach § 18 HlSchG (§ 4 Abs 2 bis 4): Verfahren, keine Anforderung der Anmeldung.
* Die Form des Titels (§ 2 Abs 2, „kann … dienen“): Kann-Regel; dass es einen Titel gibt, ist Eingabe.
* Je Topographie eine gesonderte Anmeldung (§ 9 Abs 1 HlSchG): vorausgesetzt.
* Mögliche Zusatzunterlagen (§ 3 Abs 2): ausdrücklich freiwillig.
* Die Gebühr selbst: sie ist nur als Eingabe `gebuehrGezahlt` angenommen.
* Die Folgen eines Mangels nach HlSchG (Mängelbehebung, Zurückweisung): nicht gelesen.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1 bis 4 HlSchV (Anmeldung, Unterlagen, Geheimnisse), § 6 Abs 2 (Stichtag) | `anforderungenFassung`, `ohneWeitePruefung`

namespace AustrianLawLean.HalblSchV.Anmeldung

open Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung von § 2 Abs 1 und 4 (RIS `NOR12038775`, § 6 Abs 2 verweist auf die Novelle BGBl. Nr. 428/1996).
    Vorher gilt eine andere Fassung, die nicht gelesen ist. -/
def fassung2Von : Grundlagen.Datum := ⟨1996, 8, 21⟩

/-- Beginn der Fassung von § 9 HlSchG, auf den § 2 verweist, seit 1. Juli 2005. -/
def fassung9HlSchGVon : Grundlagen.Datum := ⟨2005, 7, 1⟩

/-- Die geltenden Fassungen gelten für eine Anmeldung am Tag `anmeldetag` (Lesart: die Fassung am Tag der Anmeldung).
    @key 10002875/p6/abs2 -/
def fassungErfasst (stichtag : Grundlagen.Datum) : Bool :=
  Grundlagen.Datum.le fassung2Von stichtag && Grundlagen.Datum.le fassung9HlSchGVon stichtag

/-- Anmelder nach § 2 Abs 1 Z 2: natürliche Person mit Staatsangehörigkeit oder gewöhnlichem Aufenthaltsort, oder juristische Person
    bzw. gleichgestellte Gesellschaft mit tatsächlicher und nicht nur zum Schein bestehender Niederlassung. -/
inductive Anmelder where
  /-- Natürliche Person: Staatsangehörigkeit oder gewöhnlicher Aufenthaltsort angegeben. -/
  | natuerlich (staatsangehoerigkeitOderAufenthalt : Bool)
  /-- Juristische Person oder gleichgestellte Gesellschaft: Niederlassung angegeben. -/
  | juristisch (niederlassung : Bool)
  deriving DecidableEq, Repr

/-- Ob die Angabe nach § 2 Abs 1 Z 2 vorliegt.
    @key 10002875/p2/abs1/z2 -/
def Anmelder.angegeben : Anmelder → Bool
  | .natuerlich a => a
  | .juristisch n => n

/-- Der Antrag auf Eintragung mit den Angaben des § 2 Abs 1 bis 4. Tatsachen sind Pflichtfelder; eine Frage, die aus den Tatsachen
    nicht zu beantworten ist, ist `offen`. -/
structure Antrag where
  /-- § 2 Abs 1 Z 1: Name und Anschrift des Anmelders. -/
  nameUndAnschrift : Bool
  /-- § 2 Abs 1 Z 1: ein Vertreter ist bestellt. -/
  vertreterBestellt : Bool
  /-- § 2 Abs 1 Z 1: Name und Anschrift des Vertreters sind angegeben. -/
  vertreterAngegeben : Bool
  /-- § 2 Abs 1 Z 2: Angaben zum Anmelder. -/
  anmelder : Anmelder
  /-- § 2 Abs 3: erste nicht nur vertrauliche Verwertung der Topographie vor der Anmeldung (`offen`, wenn unbekannt). -/
  verwertungVorAnmeldung : Wertung
  /-- § 2 Abs 3: das Datum dieser Verwertung ist angegeben. -/
  verwertungsdatumAngegeben : Bool
  /-- § 2 Abs 2 mit HlSchG § 9 Abs 2 Z 1: Titel (kurze und genaue Bezeichnung) angegeben. -/
  titelAngegeben : Bool
  /-- § 2 Abs 4: der Anspruch stützt sich auf § 3 Abs 3 HlSchG. -/
  herleitung : Bool
  /-- § 2 Abs 4: Staatsangehörigkeit und gewöhnlicher Aufenthaltsort, oder der Ort der Niederlassung, des ursprünglich
      Anspruchsberechtigten. -/
  herkunftAngegeben : Bool
  /-- § 2 Abs 4: ausschließliche Zustimmung, die Topographie im EWR nicht nur vertraulich zu verwerten. -/
  zustimmungAngegeben : Bool
  /-- § 2 Abs 4: Datum der ersten nicht nur vertraulichen Verwertung in einem Mitgliedstaat der EU oder einem anderen EWR-Staat. -/
  ersteVerwertungEuAngegeben : Bool
  deriving Repr

/-- § 2 Abs 1 Z 1 und Z 2: die Angaben zum Anmelder liegen vor.
    @key 10002875/p2/abs1/z1 -/
def Antrag.anmelderAngaben (a : Antrag) : Wertung :=
  ofBool (a.nameUndAnschrift && a.anmelder.angegeben && (!a.vertreterBestellt || a.vertreterAngegeben))

/-- § 2 Abs 3: liegt eine Verwertung vor der Anmeldung, muss ihr Datum angegeben sein. Unbekannt bleibt `offen`.
    @key 10002875/p2/abs3 -/
def Antrag.verwertungsangabe (a : Antrag) : Wertung :=
  match a.verwertungVorAnmeldung with
  | ja => ofBool a.verwertungsdatumAngegeben
  | nein => ja
  | offen => offen

/-- Titel der Topographie (§ 2 Abs 2 HlSchV, mit § 9 Abs 2 Z 1 HlSchG, Pflicht der Anmeldung).
    @key 10002875/p2/abs2 -/
def Antrag.titelWert (a : Antrag) : Wertung :=
  ofBool a.titelAngegeben

/-- § 2 Abs 4: nur bei einer Herleitung nach § 3 Abs 3 HlSchG sind die drei Angaben nötig. Ohne Herleitung gibt es nichts zu prüfen.
    @key 10002875/p2/abs4 -/
def Antrag.herleitungsangaben (a : Antrag) : Wertung :=
  if a.herleitung then
    ofBool (a.herkunftAngegeben && a.zustimmungAngegeben && a.ersteVerwertungEuAngegeben)
  else ja

/-- Die Angaben des Antrags nach § 2 Abs 1 bis 4. Ein feststehender Mangel ist `nein`, auch wenn anderes offen bleibt.
    @key 10002875/p2/abs1/satz1 -/
def Antrag.angaben (a : Antrag) : Wertung :=
  und a.anmelderAngaben (und a.titelWert (und a.verwertungsangabe a.herleitungsangaben))

/-- Die Unterlagen zur Identifizierung oder Veranschaulichung der Topographie (§ 3 Abs 1 Z 1 bis 3). Lesart: eine Art genügt. -/
structure Unterlagen where
  /-- § 3 Abs 1 Z 1: Zeichnungen oder Fotos von Layouts zur Herstellung. -/
  layouts : Bool
  /-- § 3 Abs 1 Z 2: Zeichnungen oder Fotos von Masken oder ihren Teilen. -/
  masken : Bool
  /-- § 3 Abs 1 Z 3: Zeichnungen oder Fotos von einzelnen Schichten. -/
  schichten : Bool
  deriving Repr

/-- § 3 Abs 1: mindestens eine der drei Arten ist eingereicht (Lesart zu „oder“).
    @key 10002875/p3/abs1/satz1
    @key 10002875/p3/abs1/z1
    @key 10002875/p3/abs1/z2
    @key 10002875/p3/abs1/z3 -/
def Unterlagen.vorhanden (u : Unterlagen) : Bool :=
  u.layouts || u.masken || u.schichten

/-- Eine Anmeldung: Antrag, Unterlagen und die Angaben zu Trennung und Geheimnissen.
    @nicht-modelliert 10002875/p2/abs2: nur die Form des Titels (der Titel selbst ist als Eingabe geprüft)
    @nicht-modelliert 10002875/p3/abs2: Datenträger, Ausdrucke und Erläuterungen sind ausdrücklich zusätzlich und freiwillig
    @nicht-modelliert 10002875/p4/abs2: Verschluss der Geheimnis-Unterlagen (Verwahrung)
    @nicht-modelliert 10002875/p4/abs3: Übermittlung der Geheimnis-Unterlagen an die Nichtigkeitsabteilung oder das Gericht
    @nicht-modelliert 10002875/p4/abs4: Entscheidung über Akteneinsicht nach § 18 Abs 3 HlSchG durch ein rechtskundiges Mitglied
    @nicht-modelliert 10002875/p5/abs1: Inhalt des Halbleiterschutzregisters (Tag der Eintragung, Hinweis auf die Unterlagen)
    @nicht-modelliert 10002875/p5/abs2: Einsicht ohne Kopierrecht: Verfahrensregel, keine Anforderung der Anmeldung
    @nicht-modelliert 10002875/p5/abs3: Auszüge ohne Unterlagen: Verfahrensregel, keine Anforderung der Anmeldung
    @nicht-modelliert 10002875/p6/abs1: Inkrafttreten am 1. Oktober 1988, vor beiden Stichtagen ohne Wirkung auf die Rechnung -/
structure Einreichung where
  /-- Tag der Anmeldung; für die Fassung maßgeblich. -/
  anmeldetag : Grundlagen.Datum
  /-- Der Antrag nach § 2. -/
  antrag : Antrag
  /-- § 1: Antrag getrennt von den Unterlagen eingebracht. -/
  getrennt : Bool
  /-- Die Unterlagen nach § 3. -/
  unterlagen : Unterlagen
  /-- § 4 Abs 1: die Unterlagen enthalten Betriebs- oder Geschäftsgeheimnisse und sind als solche gekennzeichnet. -/
  geheimnisseGekennzeichnet : Bool
  /-- § 4 Abs 1: diese Unterlagen sind getrennt von den übrigen Teilen eingereicht. -/
  geheimnisseGetrennt : Bool
  /-- § 4 Abs 1 Satz 2: ein Zweitexemplar mit unkenntlich gemachten Teilen ist eingereicht. -/
  zweitexemplar : Bool
  /-- § 9 Abs 1 HlSchG: die Anmeldung ist schriftlich. -/
  schriftlich : Bool
  /-- § 9 Abs 2 Z 4 HlSchG: die Angaben zur Berechtigung (§ 5) und, im Fall des § 3 Abs 3, zum Anspruch sind enthalten. -/
  berechtigungAngegeben : Bool
  deriving Repr

/-- § 1: Antrag und Unterlagen sind getrennt eingebracht.
    @key 10002875/p1 -/
def Einreichung.trennungWert (e : Einreichung) : Wertung :=
  ofBool e.getrennt

/-- § 4 Abs 1: sind Geheimnisse gekennzeichnet, müssen sie getrennt eingereicht sein (Satz 1); nur mit Zweitexemplar (Satz 2) ist es `offen`.
    @key 10002875/p4/abs1 -/
def Einreichung.geheimnis (e : Einreichung) : Wertung :=
  if !e.geheimnisseGekennzeichnet || e.geheimnisseGetrennt then ja
  else if e.zweitexemplar then offen else nein

/-- Die Anforderungen der Verordnung an die Anmeldung (§§ 1 bis 4 HlSchV, Angaben nach § 2 Abs 1 bis 4).
    Ein feststehender Mangel ist `nein`. -/
def Einreichung.anforderungen (e : Einreichung) : Wertung :=
  und e.antrag.angaben (und e.trennungWert (und (ofBool e.unterlagen.vorhanden) e.geheimnis))

/-- Die Anforderungen gelten nur mit der Fassung am Tag der Anmeldung (Stichtag); davor `offen`.
    @key 10002875/p6/abs2 -/
def anforderungenZum (stichtag : Grundlagen.Datum) (e : Einreichung) : Wertung :=
  if fassungErfasst stichtag then e.anforderungen else offen

/-- Die Anforderungen am Tag der Anmeldung (`anforderungenZum`). -/
def Einreichung.anforderungenFassung (e : Einreichung) : Wertung :=
  anforderungenZum e.anmeldetag e

/-- § 10 Abs 1 HlSchG: Anforderungen des § 9 (Schriftform, Berechtigung) und der Verordnung erfüllt und Antragsgebühr gezahlt; dann
    „ohne weitere Prüfung“ eintragen. Alle Bedingungen sind notwendig: fehlt eine, ist das Ergebnis `nein`.
    @key 10002876/p10/abs1
    @key 10002876/p9/abs1
    @key 10002876/p9/abs2
    @nicht-modelliert 10002876/p9/abs3: Verordnungsermächtigung; die darauf gestützte HlSchV ist eigens modelliert
    @nicht-modelliert 10002876/p10/abs2: Inhalt des Halbleiterschutzregisters, keine Anforderung an die Anmeldung
    @nicht-modelliert 10002876/p10/abs3: Einsicht in das Register, nicht Teil der Anmeldung
    @nicht-modelliert 10002876/p10/abs4: Verordnungsermächtigung für das Register
    @nicht-modelliert 10002876/p10/abs5: Aufbewahrung der Unterlagen nach Ende des Schutzes, nicht Teil der Anmeldung
    @nicht-modelliert 10002876/p10/abs6: Aufbewahrung ohne Eintragung, nicht Teil der Anmeldung -/
def Einreichung.ohneWeitePruefung (e : Einreichung) (gebuehrGezahlt : Bool) : Wertung :=
  und e.anforderungenFassung (ofBool (e.schriftlich && e.berechtigungAngegeben && gebuehrGezahlt))

/-- Ein Beispiel für einen vollständigen Antrag: natürliche Person mit Staatsangehörigkeit, keine frühere Verwertung. -/
def musterAntrag : Antrag :=
  { nameUndAnschrift := true, vertreterBestellt := false, vertreterAngegeben := false, anmelder := .natuerlich true, verwertungVorAnmeldung := nein,
    verwertungsdatumAngegeben := false, titelAngegeben := true, herleitung := false, herkunftAngegeben := false,
    zustimmungAngegeben := false, ersteVerwertungEuAngegeben := false }

/-- Ein Beispiel für eine Einreichung mit einer Layout-Zeichnung, getrennt eingereicht, ohne Geheimnisse. -/
def musterEinreichung : Einreichung :=
  { anmeldetag := ⟨2020, 5, 10⟩, antrag := musterAntrag, getrennt := true,
    unterlagen := { layouts := true, masken := false, schichten := false },
    geheimnisseGekennzeichnet := false, geheimnisseGetrennt := false, zweitexemplar := false,
    schriftlich := true, berechtigungAngegeben := true }

/-- Varianten des Musterfalls für die Beispiele. -/
def mitVerwertung (v : Wertung) (datumAngegeben : Bool) : Einreichung :=
  { musterEinreichung with antrag := { musterAntrag with verwertungVorAnmeldung := v, verwertungsdatumAngegeben := datumAngegeben } }

def mitHerleitung (zustimmung : Bool) : Einreichung :=
  { musterEinreichung with antrag := { musterAntrag with herleitung := true, herkunftAngegeben := true, zustimmungAngegeben := zustimmung, ersteVerwertungEuAngegeben := true } }

def mitTag (t : Grundlagen.Datum) : Einreichung := { musterEinreichung with anmeldetag := t }

example : musterEinreichung.ohneWeitePruefung true = ja := rfl
example : musterEinreichung.ohneWeitePruefung false = nein := rfl
example : (mitVerwertung ja false).anforderungen = nein := rfl
example : (mitVerwertung ja true).anforderungen = ja := rfl
example : (mitVerwertung offen false).anforderungen = offen := rfl
example : (mitHerleitung false).anforderungen = nein := rfl
example : (mitHerleitung true).anforderungen = ja := rfl
example : { musterEinreichung with getrennt := false }.anforderungen = nein := rfl
example : { musterEinreichung with geheimnisseGekennzeichnet := true }.anforderungen = nein := rfl
example : { musterEinreichung with geheimnisseGekennzeichnet := true, zweitexemplar := true }.anforderungen = offen := rfl
example : { musterEinreichung with geheimnisseGekennzeichnet := true, geheimnisseGetrennt := true }.anforderungen = ja := rfl
example : { musterEinreichung with antrag := { musterAntrag with vertreterBestellt := true } }.anforderungen = nein := rfl
example : { musterEinreichung with schriftlich := false }.ohneWeitePruefung true = nein := rfl
example : { musterEinreichung with berechtigungAngegeben := false }.ohneWeitePruefung true = nein := rfl
example : (mitTag ⟨1996, 8, 20⟩).anforderungenFassung = offen := rfl
example : (mitTag ⟨1996, 8, 21⟩).anforderungenFassung = offen := rfl
example : (mitTag ⟨2005, 6, 30⟩).anforderungenFassung = offen := rfl
example : (mitTag ⟨2005, 7, 1⟩).anforderungenFassung = ja := rfl

/-- Ein fehlender Name oder eine fehlende Anschrift des Anmelders macht die Anforderungen feststehend nicht erfüllt. -/
theorem halbl_fehlender_name_nein (e : Einreichung) (h : e.antrag.nameUndAnschrift = false) : e.anforderungen = nein := by
  simp [Einreichung.anforderungen, Antrag.angaben, Antrag.anmelderAngaben, h, und, ofBool]

/-- Vor dem Stichtag ist das Ergebnis `offen`, unabhängig von den Angaben. -/
theorem halbl_vor_stichtag_offen (e : Einreichung) (stichtag : Grundlagen.Datum) (h : fassungErfasst stichtag = false) :
    anforderungenZum stichtag e = offen := by
  simp [anforderungenZum, h]

/-- Ohne Antragsgebühr gibt es nie eine Eintragung ohne weitere Prüfung. -/
theorem halbl_ohne_gebuehr_nie_ja (e : Einreichung) : e.ohneWeitePruefung false ≠ ja := by
  unfold Einreichung.ohneWeitePruefung
  cases e.anforderungenFassung <;> cases e.schriftlich <;> cases e.berechtigungAngegeben <;> simp [und, ofBool]


end AustrianLawLean.HalblSchV.Anmeldung
