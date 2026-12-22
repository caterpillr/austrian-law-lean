import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bauordnung für Wien: kurzfristige Vermietung einer Wohnung (§§ 7a, 119, 129)

Fassung: RIS, geltende Fassung am 22. Dezember 2026, CC BY 4.0. § 7a: LWI40018419, § 119:
LWI40018420, § 129: LWI40017756.

§ 119 Abs 2a BO für Wien: „Eine Wohnung darf außer unmittelbar für Wohnzwecke nur für folgende
Nutzungen verwendet werden: a) solche, die üblicherweise in Wohnungen ausgeübt werden; die
gewerbliche Nutzung für kurzfristige Beherbergungszwecke stellt keine solche Tätigkeit dar, b) eine
90 Tage pro Kalenderjahr nicht überschreitende vorübergehende kurzfristige Vermietung der Wohnung,
für die eine Verpflichtung zur Entrichtung einer Ortstaxe nach dem Wiener Tourismusförderungsgesetz
in der jeweils geltenden Fassung besteht, wenn die Vermieterin oder der Vermieter ihren oder seinen
Wohnsitz in dieser Wohnung nicht dauerhaft aufgibt und nicht bereits eine andere Wohnung in Wien auf
diese Weise vermietet. Eine über die Grenzen der lit. a und b hinausgehende Vermietung, für die eine
Verpflichtung zur Entrichtung einer Ortstaxe nach dem Wiener Tourismusförderungsgesetz besteht, ist
nach dem 1.7.2024 nur mit einer Ausnahmebewilligung gemäß § 129 Abs. 1a zulässig.“

§ 129 Abs 1a: „Die zweckwidrige Verwendung einer oder mehrerer Wohnungen innerhalb eines Gebäudes
über die Grenzen des § 119 Abs. 2a lit. a und b hinaus, ist nach dem 1.7.2024 nur mittels
Ausnahmebewilligung zulässig. Die Behörde kann die Beendigung der zweckwidrigen Verwendung
auftragen. Eine Ausnahmebewilligung für eine Wohnung ist auf höchstens fünf Jahre zu befristen und
bei Einhaltung der sonstigen baurechtlichen Bestimmungen soweit erforderlich unter Auflagen zu
erteilen, wenn 1. sich die Wohnung nicht in einer Wohnzone oder in der Widmungskategorie „Grünland –
Erholungsgebiet – Kleingartengebiet“, „Grünland – Erholungsgebiet – Kleingartengebiet für
ganzjähriges Wohnen“ oder auf vorübergehend kleingärtnerisch genutzten Flächen befindet, 2. für die
Errichtung der Wohnung keine Wohnbaufördermittel in Anspruch genommen worden sind, 3. die Mehrzahl
der Wohnungen im betreffenden Gebäude weiterhin zu Wohnzwecken im Sinne des § 119 Abs. 2 und 2a
genutzt wird und 4. dadurch nicht mehr als 50 vH der Nutzungseinheiten (§ 119 Abs. 1) des Gebäudes
der gewerblichen Nutzung für kurzfristige Beherbergungszwecke dienen. Dem Antrag ist die
schriftliche Zustimmung der Eigentümerin oder des Eigentümers (aller Miteigentümerinnen und
Miteigentümer) des Gebäudes beizulegen. Nach Ablauf der Befristung können bei Vorliegen der
Voraussetzung neuerliche Ausnahmebewilligungen erteilt werden.“

§ 7a Abs 3: „Aufenthaltsräume in Wohnzonen, die als Wohnung oder Teile einer solchen Wohnung im
Zeitpunkt der Festsetzung der Wohnzone gewidmet waren oder rechtmäßig verwendet wurden oder später
neu errichtet werden, sind auch weiterhin nur als Wohnung oder Teile einer Wohnung zu verwenden. Ein
Aufenthaltsraum wird auch dann als Wohnung oder Teil einer Wohnung verwendet, wenn in ihm auch
Tätigkeiten ausgeübt werden, die zwar nicht unmittelbar Wohnzwecken dienen, jedoch üblicherweise in
Wohnungen ausgeübt werden; die gewerbliche Nutzung für kurzfristige Beherbergungszwecke stellt keine
solche Tätigkeit dar.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Stichtag

Modelliert ist nur die Fassung ab 10. November 2026 (Novelle LGBl. für Wien Nr. 40/2026). Sie hat in
lit b die Bedingung ergänzt, dass nicht schon eine andere Wohnung in Wien so vermietet wird. Für
Nutzungen davor antwortet das Modul `nichtEntschieden`. Die Bauordnungsnovelle 2023 (LGBl. für Wien
Nr. 37/2023, in Kraft 14. Dezember 2023) hat die Regeln ‚nach dem 1.7.2024‘ eingeführt; sie lässt
anhängige Verfahren nach altem Recht weiterlaufen und enthält, soweit gelesen, keinen Bestandsschutz
für bestehende Kurzzeitvermietungen. Auch die Novelle 2026 lässt nur am 10. Oktober 2026 anhängige
Verfahren nach altem Recht (Art IV LGBl. für Wien Nr. 40/2026): Bestehende Vermietungen haben keinen
Bestandsschutz.

## Rechtsprechung

* **Zustimmung nach § 129 Abs 1a** (VwGH 27.8.2025, Ra 2025/05/0007): ECLI:AT:VWGH:2025:RA2025050007.L10: »Die in einem Wohnungseigentumsvertrag enthaltene Zustimmung der Wohnungseigentümer zur Kurzzeitvermietung stellt keine Zustimmung iSd § 129 Abs. 1a BO dar und vermag in diesem Regelungskontext die "liquide" Zustimmung aller Miteigentümer zu einem konkreten Vorhaben nicht zu ersetzen.«
* **Wohnzone, gewerbliche Nutzung** (VwGH 24.5.2022, Ro 2020/05/0029, ECLI:AT:VWGH:2022:RO2020050029.J03,
  zur Fassung LGBl. 69/2018, also vor der Novelle 2023): Die regelmäßige Vermietung zu
  Beherbergungszwecken gegen Entgelt soll in Wohnzonen ausgeschlossen sein; Dienstleistungen sind dafür
  nicht nötig.
* **Wohnbaufördermittel** (VwGH 11.11.2026, Ro 2024/05/0009, ECLI:AT:VWGH:2026:RO2024050009.J01): Zu Z 2
  zählt die Sanierungsförderung nach dem II. Hauptstück des WWFSG 1989 nicht. Das Modul fragt nach Mitteln
  für die Errichtung, wie der Wortlaut.

## Lesarten und Befunde

* **lit b in der Wohnzone:** § 7a Abs 3 schließt nur die gewerbliche Nutzung aus. Ob die Vermietung nach
  lit b in einer Wohnzone erlaubt ist, ist hier nicht belegt: `nichtEntschieden`
  (`lit_b_in_der_wohnzone_offen`). Über die Grenzen von lit b hinaus ist in der Wohnzone keine
  Ausnahmebewilligung möglich (`wohnzone_keine_ausnahme`).
* **lit a:** Eine ortstaxepflichtige Vermietung, die lit b nicht erfüllt, wird als über die Grenzen der
  lit a und b hinausgehend behandelt. Ob eine einzelne, nicht gewerbliche Vermietung ‚üblicherweise in
  Wohnungen ausgeübt‘ wird, prüft das Modul nicht.
* **Zustimmung:** Eine vorweg im Vertrag erklärte Zustimmung genügt nach dem VwGH nicht
  (`vertragsklausel_ersetzt_zustimmung_nicht`).
* **Ein Privatrechtsvertrag ändert die Bauordnung nicht:** Die Funktionen dieses Moduls haben keinen
  Parameter für eine Vertragsklausel, mit der die Vermietung erlaubt würde.

## Nicht modelliert

Die Ortstaxe selbst (Wiener Tourismusförderungsgesetz), das Gewerberecht, das Wiener
Kurzzeitvermietungsregistergesetz (ab 1. Jänner 2027: Registrierung, bestehende Angebote bis
1. April 2027), die übrigen baurechtlichen Bestimmungen und Auflagen, Verwaltungsstrafen (§ 135),
Umwidmungen in Beherbergungsstätten (§ 7g), Ausnahmen von der Wohnzone nach § 7a Abs 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7a, 119 Abs 2a, 129 Abs 1a BO für Wien, VwGH Ra 2025/05/0007 | `lit_b_in_der_wohnzone_offen`, `vertragsklausel_ersetzt_zustimmung_nicht`

set_option autoImplicit false

namespace AustrianLawLean.WrBO.KurzfristigeVermietung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Was die Bauordnung zu einer ortstaxepflichtigen kurzfristigen Vermietung sagt. -/
inductive Erlaubnis where
  /-- Zulässig ohne Bewilligung (§ 119 Abs 2a lit b). -/
  | ohneBewilligung
  /-- Nur mit Ausnahmebewilligung nach § 129 Abs 1a; die Voraussetzungen Z 1 bis 4 liegen vor. -/
  | nurMitAusnahmebewilligung
  /-- Bewilligungspflichtig, aber eine der Voraussetzungen Z 1 bis 4 fehlt. -/
  | ausnahmeNichtMoeglich
  /-- Das Modell entscheidet nicht. -/
  | nichtEntschieden
  deriving DecidableEq, Repr

/-- Die Vermietung und das Haus. Jede Angabe kann unbekannt sein (`none`). -/
structure Vermietung where
  /-- Tag der Nutzung, für die die Antwort gilt. -/
  stichtag : Datum
  /-- Verpflichtung zur Entrichtung einer Ortstaxe. -/
  ortstaxepflichtig : Option Bool
  /-- Tage im Kalenderjahr, an denen die Wohnung so vermietet wird. -/
  tageImJahr : Option Nat
  /-- Der Wohnsitz in der Wohnung wird nicht dauerhaft aufgegeben. -/
  wohnsitzBleibt : Option Bool
  /-- Die Vermieterin oder der Vermieter vermietet bereits eine andere Wohnung in Wien auf diese Weise. -/
  andereWohnungInWien : Option Bool
  /-- Die Wohnung liegt in einer Wohnzone. -/
  wohnzone : Option Bool
  /-- Die Wohnung liegt in einer der in Z 1 genannten Kleingarten-Flächen. -/
  kleingartenflaeche : Option Bool
  /-- Für die Errichtung der Wohnung wurden Wohnbaufördermittel in Anspruch genommen. -/
  wohnbaufoerderung : Option Bool
  /-- Wohnungen im Gebäude insgesamt. -/
  wohnungen : Option Nat
  /-- Davon nach der Bewilligung weiterhin zu Wohnzwecken genutzt. -/
  wohnungenZuWohnzwecken : Option Nat
  /-- Nutzungseinheiten im Gebäude insgesamt. -/
  nutzungseinheiten : Option Nat
  /-- Davon nach der Bewilligung der gewerblichen kurzfristigen Beherbergung dienend. -/
  einheitenBeherbergung : Option Nat
  deriving DecidableEq, Repr

/-- Eine Tatsache als `Wertung`; unbekannt ist `offen`. -/
def vielleicht : Option Bool → Wertung
  | some b => Wertung.ofBool b
  | none => .offen

/-- Beginn der modellierten Fassung: 10. November 2026 (LGBl. für Wien Nr. 40/2026). -/
def fassungAb : Datum := ⟨2026, 11, 10⟩

/-- Ob das Modul für den Tag antwortet. -/
def imModellierten (tag : Datum) : Bool := Datum.le fassungAb tag

/-- § 119 Abs 2a lit b: „90 Tage pro Kalenderjahr nicht überschreitende“ Vermietung. -/
def hoechstensNeunzigTage (tage : Nat) : Bool := decide (tage ≤ 90)

/-- § 119 Abs 2a lit b ohne die Ortstaxepflicht: Dauer, Wohnsitz, keine andere Wohnung. -/
def litB (v : Vermietung) : Wertung :=
  (vielleicht (v.tageImJahr.map hoechstensNeunzigTage)).und
    ((vielleicht v.wohnsitzBleibt).und (vielleicht (v.andereWohnungInWien.map (!·))))

/-- § 129 Abs 1a Z 3: Die Mehrzahl der Wohnungen wird weiterhin zu Wohnzwecken genutzt. -/
def mehrzahlWohnt (wohnzweck gesamt : Nat) : Bool := decide (gesamt < 2 * wohnzweck)

/-- § 129 Abs 1a Z 4: nicht mehr als 50 vH der Nutzungseinheiten dienen der Beherbergung. -/
def hoechstensHaelfte (beherbergung gesamt : Nat) : Bool := decide (2 * beherbergung ≤ gesamt)

/-- Zwei Zahlen, die beide bekannt sein müssen. -/
def beide (f : Nat → Nat → Bool) : Option Nat → Option Nat → Wertung
  | some a, some b => Wertung.ofBool (f a b)
  | _, _ => .offen

/-- § 129 Abs 1a Z 1 bis 4: ob eine Ausnahmebewilligung möglich ist. -/
def ausnahmeVoraussetzungen (v : Vermietung) : Wertung :=
  ((vielleicht (v.wohnzone.map (!·))).und (vielleicht (v.kleingartenflaeche.map (!·)))).und
    ((vielleicht (v.wohnbaufoerderung.map (!·))).und
      ((beide mehrzahlWohnt v.wohnungenZuWohnzwecken v.wohnungen).und
        (beide hoechstensHaelfte v.einheitenBeherbergung v.nutzungseinheiten)))

/-- Die Entscheidung über die Bewilligung, wenn lit b nicht erfüllt ist. -/
def ueberLitBHinaus (v : Vermietung) : Erlaubnis :=
  match ausnahmeVoraussetzungen v with
  | .ja => .nurMitAusnahmebewilligung
  | .nein => .ausnahmeNichtMoeglich
  | .offen => .nichtEntschieden

/-- §§ 7a Abs 3, 119 Abs 2a, 129 Abs 1a: Was gilt für diese Vermietung? Nur ortstaxepflichtige
    Vermietungen ab dem Fassungsbeginn werden entschieden. -/
def erlaubnis (v : Vermietung) : Erlaubnis :=
  if imModellierten v.stichtag && v.ortstaxepflichtig == some true then
    match litB v with
    | .ja => if v.wohnzone == some false then .ohneBewilligung else .nichtEntschieden
    | .nein => ueberLitBHinaus v
    | .offen => .nichtEntschieden
  else .nichtEntschieden

/-- Wie die schriftliche Zustimmung nach § 129 Abs 1a vorliegt. -/
inductive Zustimmung129 where
  /-- Nur eine vorweg im Wohnungseigentumsvertrag erklärte Zustimmung. -/
  | nurImWohnungseigentumsvertrag
  /-- Schriftliche Erklärung zum konkreten Vorhaben; `vonAllen`: alle Miteigentümer haben erklärt. -/
  | zumVorhaben (vonAllen : Bool)
  deriving DecidableEq, Repr

/-- Ob die Zustimmung dem Antrag nach § 129 Abs 1a genügt (VwGH Ra 2025/05/0007). -/
def genuegtDemAntrag : Zustimmung129 → Bool
  | .nurImWohnungseigentumsvertrag => false
  | .zumVorhaben vonAllen => vonAllen

/-- § 129 Abs 1a: Die Ausnahmebewilligung ist auf höchstens fünf Jahre zu befristen. -/
def befristungZulaessig (monate : Nat) : Bool := decide (monate ≤ 60)

/-- Beispiel: eine Wohnung, außerhalb der Wohnzone, 60 Tage im Jahr, alle übrigen Bedingungen erfüllt. -/
def beispiel : Vermietung :=
  { stichtag := ⟨2026, 12, 22⟩, ortstaxepflichtig := some true, tageImJahr := some 60,
    wohnsitzBleibt := some true, andereWohnungInWien := some false, wohnzone := some false,
    kleingartenflaeche := some false, wohnbaufoerderung := some false, wohnungen := some 6,
    wohnungenZuWohnzwecken := some 5, nutzungseinheiten := some 7, einheitenBeherbergung := some 1 }

/-- Die Beispielvermietung braucht keine Bewilligung. -/
theorem beispiel_ohne_bewilligung : erlaubnis beispiel = .ohneBewilligung := by decide

/-- Grenze: 90 Tage sind noch lit b, 91 Tage nicht mehr. -/
theorem neunzig_tage_grenze :
    erlaubnis { beispiel with tageImJahr := some 90 } = .ohneBewilligung ∧
    erlaubnis { beispiel with tageImJahr := some 91 } = .nurMitAusnahmebewilligung := by decide

/-- Wohnsitz aufgegeben oder schon eine andere Wohnung so vermietet: Bewilligung nötig. -/
theorem lit_b_bedingungen :
    erlaubnis { beispiel with wohnsitzBleibt := some false } = .nurMitAusnahmebewilligung ∧
    erlaubnis { beispiel with andereWohnungInWien := some true } = .nurMitAusnahmebewilligung := by decide

/-- In der Wohnzone bleibt die Vermietung nach lit b offen. -/
theorem lit_b_in_der_wohnzone_offen :
    erlaubnis { beispiel with wohnzone := some true } = .nichtEntschieden := by decide

/-- Über lit b hinaus gibt es in der Wohnzone und auf Kleingartenflächen keine Ausnahme. -/
theorem wohnzone_keine_ausnahme :
    erlaubnis { beispiel with wohnzone := some true, tageImJahr := some 120 } = .ausnahmeNichtMoeglich ∧
    erlaubnis { beispiel with kleingartenflaeche := some true, tageImJahr := some 120 }
      = .ausnahmeNichtMoeglich := by decide

/-- Wohnbaufördermittel für die Errichtung schließen die Ausnahme aus. -/
theorem foerderung_keine_ausnahme :
    erlaubnis { beispiel with wohnbaufoerderung := some true, tageImJahr := some 120 }
      = .ausnahmeNichtMoeglich := by decide

/-- Grenze Z 3: Bei 6 Wohnungen sind 4 die Mehrzahl, 3 nicht. -/
theorem mehrzahl_grenze :
    erlaubnis { beispiel with tageImJahr := some 120, wohnungenZuWohnzwecken := some 4 }
      = .nurMitAusnahmebewilligung ∧
    erlaubnis { beispiel with tageImJahr := some 120, wohnungenZuWohnzwecken := some 3 }
      = .ausnahmeNichtMoeglich := by decide

/-- Beispiel mit 6 Nutzungseinheiten, davon `n` für die Beherbergung, 120 Tage. -/
def mitEinheiten (n : Nat) : Vermietung :=
  { beispiel with tageImJahr := some 120, nutzungseinheiten := some 6, einheitenBeherbergung := some n }

/-- Grenze Z 4: Bei 6 Nutzungseinheiten sind 3 noch zulässig, 4 nicht. -/
theorem haelfte_grenze :
    erlaubnis (mitEinheiten 3) = .nurMitAusnahmebewilligung ∧
    erlaubnis (mitEinheiten 4) = .ausnahmeNichtMoeglich := by decide

/-- Stichtag: am 9. November 2026 noch nicht, ab 10. November 2026 entschieden. -/
theorem fassung_grenze :
    erlaubnis { beispiel with stichtag := ⟨2026, 11, 9⟩ } = .nichtEntschieden ∧
    erlaubnis { beispiel with stichtag := ⟨2026, 11, 10⟩ } = .ohneBewilligung := by decide

/-- Unbekanntes bleibt offen: Ortstaxe, Tage, Wohnzone oder Förderung nicht angegeben. -/
theorem unbekannt_bleibt_offen :
    erlaubnis { beispiel with ortstaxepflichtig := none } = .nichtEntschieden ∧
    erlaubnis { beispiel with ortstaxepflichtig := some false } = .nichtEntschieden ∧
    erlaubnis { beispiel with tageImJahr := none } = .nichtEntschieden ∧
    erlaubnis { beispiel with wohnzone := none } = .nichtEntschieden ∧
    erlaubnis { beispiel with tageImJahr := some 120, wohnbaufoerderung := none } = .nichtEntschieden ∧
    erlaubnis { beispiel with tageImJahr := some 120, wohnungen := none } = .nichtEntschieden := by decide

/-- Eine Voraussetzung, die feststeht und fehlt, entscheidet auch, wenn andere unbekannt sind. -/
theorem eine_fehlende_voraussetzung_genuegt :
    erlaubnis { beispiel with tageImJahr := some 120, wohnzone := some true, wohnbaufoerderung := none }
      = .ausnahmeNichtMoeglich := by decide

/-- VwGH: Die Klausel im Wohnungseigentumsvertrag ist keine Zustimmung nach § 129 Abs 1a. -/
theorem vertragsklausel_ersetzt_zustimmung_nicht :
    genuegtDemAntrag .nurImWohnungseigentumsvertrag = false ∧
    genuegtDemAntrag (.zumVorhaben true) = true ∧ genuegtDemAntrag (.zumVorhaben false) = false := by decide

/-- Grenze: 60 Monate sind zulässig, 61 nicht. -/
theorem befristung_grenze :
    befristungZulaessig 60 = true ∧ befristungZulaessig 61 = false := by decide

end AustrianLawLean.WrBO.KurzfristigeVermietung
