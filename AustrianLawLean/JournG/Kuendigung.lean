import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Journalistengesetz: Geltungsbereich, Urlaub und Kündigungsfrist der Redakteure (§§ 1, 3, 4, 10, 14 JournG)

Journalistengesetz (JournG), StGBl. Nr. 88/1920, Gesetzesnummer 10008068. Fassung: RIS, geltende Fassung am
13. Dezember 2026, CC BY 4.0. § 1 (`NOR12161616`), § 3 (`NOR12092355`), § 4 (`NOR12092356`),
§ 10 (`NOR12092362`), § 14 (`NOR12092366`). Die Stellen gelten in diesen Fassungen seit 1. 9. 1999 (§ 1), 1. 1. 1984 (§ 3)
bzw. 29. 2. 1920 (§§ 4, 10, 14), laut den „ab“-Daten der RIS-Liste.

Fassung: RIS, geltende Fassung am 22. Dezember 2026, Insolvenzordnung (IO), Gesetzesnummer 10001736: § 25 (`NOR40236896`).

Zitate:
* **§ 1 Abs 1 JournG:** „Die Vorschriften dieses Gesetzes gelten für alle mit der Verfassung des Textes oder mit der Zeichnung
  von Bildern betrauten Mitarbeiter einer Zeitungsunternehmung, die mit festen Bezügen angestellt sind und diese Tätigkeit nicht
  bloß als Nebenbeschäftigung ausüben (Redakteure, Schriftleiter).“
* **§ 1 Abs 2 JournG:** „Die Vorschriften dieses Gesetzes gelten sinngemäß für die Mitarbeiter einer Nachrichtenagentur, einer
  Rundfunkunternehmung (Ton- oder Bildfunk) oder einer Filmunternehmung, die mit der Gestaltung des Textes oder mit der
  Herstellung von Bildern (Laufbildern) über aktuelles Tagesgeschehen betraut und mit festen Bezügen angestellt sind und diese
  Tätigkeit nicht bloß als Nebenbeschäftigung ausüben.“
* **§ 3 JournG:** „Die Dauer des dem Redakteur zu gewährenden jährlichen Urlaubes muß mindestens 30 Werktage, nach mehr als
  zehnjähriger Dauer des Arbeitsverhältnisses 39 Werktage betragen, innerhalb welcher Zeit die festen Bezüge fortlaufen. Im übrigen
  gilt Artikel I Abschnitt 1 des Bundesgesetzes vom 7. Juli 1976 betreffend die Vereinheitlichung des Urlaubsrechtes und die
  Einführung einer Pflegefreistellung, BGBl. Nr. 390.“
* **§ 4 JournG:** „Die Kündigungsfrist muß mindestens drei Monate betragen und erhöht sich nach fünfjähriger ununterbrochener
  Dauer des Arbeitsverhältnisses mit jedem Jahre um einen Monat bis zum Höchstausmaß von einem Jahr.“
* **§ 25 Abs 1 IO** (Insolvenzordnung, `NOR40236896`, Fassung am 22. Dezember 2026, aus Satz 2 Schlussteil): „vom Insolvenzverwalter unter Einhaltung der gesetzlichen, kollektivvertraglichen oder der zulässigerweise vereinbarten kürzeren
  Kündigungsfrist unter Bedachtnahme auf die gesetzlichen Kündigungsbeschränkungen gelöst werden.“
* **§ 10 JournG:** „Wird die Zeitungsunternehmung aufgelassen, so kann dem Redakteur nur unter Einhaltung einer Kündigungsfrist
  von mindestens sechs Monaten gekündigt werden, wenn nicht gemäß § 4 oder zufolge Vertrages eine längere Kündigungsfrist
  einzuhalten ist.“
* **§ 14 JournG:** „Die Rechte, die den Redakteuren auf Grund dieses Gesetzes zustehen, können durch den Arbeitsvertrag weder
  aufgehoben noch beschränkt werden.“

## Wie das Modell liest

* **Geltungsbereich (§ 1):** Die Tatbestandsmerkmale „Zeitungsunternehmung“, „feste Bezüge“ und die Betrauung mit Text oder Bild
  sind Tatsachen (Pflichtfelder). „Nicht bloß als Nebenbeschäftigung“ ist eine Wertung (Parameter `Wertung`, ohne Voreinstellung);
  ebenso, ob eine Nachrichtenagentur, Rundfunk- oder Filmunternehmung „sinngemäß“ erfasst ist (Abs 2). Ergebnis ist eine
  `Wertung` nach Kleene (`geltung`): ein feststehend fehlendes Merkmal ergibt `nein`, auch wenn eine andere Wertung offen ist.
* **Urlaub (§ 3):** „mindestens 30 Werktage, nach mehr als zehnjähriger Dauer des Arbeitsverhältnisses 39 Werktage“: Das Gesetz nennt **Mindestwerte**, keinen Höchstwert; ein Vertrag kann mehr
  geben. Das Modell rechnet das gesetzliche Mindestausmaß (`urlaubMindestWerktage`). Es misst die Dauer an einem Stichtag
  vom Eintritt aus: mehr als zehn Jahre heißt, der Stichtag liegt nach dem zehnten Jahrestag des Eintritts
  (`urlaubMindestWerktage`). Der Stichtag (Beginn des Urlaubsjahres, Tag der Urlaubsvereinbarung) ist ein Parameter; welcher gemeint ist,
  sagt § 3 JournG nicht (**Lesart**). Am zehnten Jahrestag selbst gelten „genau zehn Jahre“ als noch nicht „mehr als zehnjährig“ (**Lesart** der Randzählung).
* **Kündigungsfrist (§ 4):** Drei Monate; „nach fünfjähriger ununterbrochener Dauer“ erhöht sie sich „mit jedem Jahre um einen
  Monat“ bis zu zwölf Monaten. **Lesart** (`kuendigungsfristMonate`): Mit dem Tag, an dem fünf Jahre vollendet sind, beträgt sie
  vier Monate, mit jedem weiteren vollendeten Jahr einen Monat mehr, ab dem 13. vollendeten Jahr zwölf Monate. Das Gesetz zählt
  die Erhöhungen nicht aus; die andere Lesart, in der die erste Erhöhung erst nach dem sechsten vollendeten Jahr eintritt
  (`kuendigungsfristMonateSpaet`), wird nicht gewählt. Die beiden Lesarten liegen nie mehr als einen Monat auseinander, und die des
  Modells ist nie kürzer (`lesarten_zaehlung`, `lesarten_hoechstens_ein_monat`); ab dem 14. vollendeten Jahr sind beide zwölf Monate.
* **Auflassung (§ 10):** Die Frist beträgt mindestens sechs Monate, aber nie weniger als die Frist nach § 4 oder die
  vereinbarte (`kuendigungsfristAuflassung`).
* **Unabdingbarkeit (§ 14):** „Weder aufgehoben noch beschränkt“ wird als Günstigkeitsvergleich gelesen: Eine vereinbarte
  Kündigungsfrist, die kürzer als die gesetzliche ist, gilt nicht, eine längere schon (`massgeblicheFrist`, **Lesart**: § 4
  sagt selbst „mindestens“, die Richtung „länger ist günstiger“ stammt aus dem Zweck des Gesetzes).

## Rechtsprechung

Abgefragt bei der Justiz: `ris.py judikatur "JournG §1"` (11 Treffer, 10 gezeigt), `"JournG §3"`, `"JournG §4"`, `"JournG §14"`
(je keine Treffer), `"JournG §10"` (ein Treffer). Gelesen im Wortlaut des Rechtssatzes:
* **RS0063083** (OGH 9 ObS 16/93, `ECLI:AT:OGH0002:1993:RS0063083`): »Die Eröffnung des Konkurses ist nicht als Auflösung des
  Unternehmens im Sinne des § 10 JournG anzusehen.« Das Modell setzt das um (Anwendung): Bei Konkurseröffnung gilt die Frist des § 4, nicht die
  Mindestfrist von sechs Monaten (`Anlass`, `konkurs_keine_auflassung`).
* **RS0112496** (OGH 9 ObA 67/99i, `ECLI:AT:OGH0002:1999:RS0112496`): Im Fall der Auflassung der Zeitungsunternehmung sei
  »§ 20 Abs 2 AngG - Einhaltung eines Kündigungstermins - anzuwenden«, weil das JournG keine günstigere Regelung des Kündigungstermins
  enthalte. Das ist der Grund, warum das Modell keinen Kündigungstermin rechnet (siehe „Nicht modelliert“).
* **RS0063021** (OGH 4 Ob 184/82 u. a., `ECLI:AT:OGH0002:1983:RS0063021`): Zeitungsunternehmung als Einheit der Mittel, die
  »ausschließlich auf die Herausgabe eines bestimmten Blattes gerichtet sind«, »weitgehend« nach der Verkehrsauffassung. Das Modell
  führt `zeitungsunternehmung` deshalb als Tatsache, die der Aufrufer nach diesem Rechtssatz entscheidet.
* **RS0063034** (OGH 4 Ob 33/84, `ECLI:AT:OGH0002:1984:RS0063034`): Der Begriff des »aktuellen Tagesgeschehens« sei »nur im Sinn
  eines bloßen Aktualitätsbezuges des Inhaltes der Berichterstattung zu verstehen und darf daher nicht eng ausgelegt werden« (zu
  Abs 2): Maßstab für die Wertung `aktuellesTagesgeschehen`.
* **RS0063016** (OGH 4 Ob 152/57 u. a.): Das JournG findet auf fest besoldete, hauptberuflich tätige Mitarbeiter von reinen
  Fachschriften und Werbeschriften keine Anwendung; **RS0111275** (OGH 9 ObA 229/98m): Es findet auf periodische Schriften Anwendung,
  die sich vorwiegend mit dem aktuellen Tagesgeschehen befassen. Beide gehören zur Tatsache `zeitungsunternehmung` (Aufrufer).

Zu § 25 IO abgefragt am 22. Dezember 2026 (`ris.py judikatur "IO §25" --gericht Justiz`); zum JournG darunter keine Entscheidung gefunden.
Zur Vorgängerbestimmung § 25 Abs 1 KO (am 23. Dezember 2026 gelesen):
* **RS0028779** (OGH 4 Ob 61/73 u. a., `ECLI:AT:OGH0002:1973:RS0028779`): »Der Masseverwalter ist bei der nach § 25 KO innerhalb Monatsfrist nach der Konkurseröffnung vorgenommenen Kündigung zwar an die gesetzliche Kündigungsfrist, falls eine kürzere Kündigungsfrist nicht vereinbart wurde, gebunden«.
* **OGH 4 Ob 88, 89/78**, 19. 12. 1978, SZ 51/186, Spruch, `ECLI:AT:OGH0002:1978:0040OB00089.78.1219.000`: »Bei Ausübung seines (außerordentlichen) Kündigungsrechtes nach § 25 Abs. 1 KO ist der Masseverwalter nur an die gesetzliche - oder vereinbarte kürzere - Kündigungsfrist«.
  OGH 4 Ob 39/79, 4. 3. 1980, SZ 53/34, folgt dem ausdrücklich. Streitig war dort der Kündigungstermin; dass eine **längere** vereinbarte
  Frist nicht bindet, ist der Obersatz dieser Entscheidungen, kein eigens entschiedener Streitpunkt. Für § 25 IO und das JournG ist
  es eine **Analogie**.
* **RS0120259** (OGH 8 ObS 16/04t u. a., `ECLI:AT:OGH0002:2005:RS0120259`): Auch der Austritt nach § 25 Abs 1 begründet einen Anspruch auf
  Kündigungsentschädigung »unter Beachtung der vereinbarten längeren Kündigungsfrist im Sinn des § 3 Abs 3 zweiter Satz IESG und des
  Kündigungstermins«. Das betrifft den Anspruch des Arbeitnehmers beim Austritt, den das Modell nicht rechnet; über die Frist, die der
  Verwalter beim Kündigen einhalten muss, sagt dieser Satz nichts.
* **RS0134935** (OGH 8 ObS 5/23b, `ECLI:AT:OGH0002:2024:RS0134935`): Ob eine längere Frist wegen längerer Dienstzeit erreicht ist, richtet
  sich nach dem letztmöglichen Kündigungszeitpunkt: »Relevanter Stichtag ist also der Tag, an dem für den anvisierten Endtermin unter
  Wahrung der kürzeren Frist letztmöglich die Kündigung ausgesprochen werden kann.« Entschieden zu § 25 IO und § 20 Abs 2 AngG; für die
  Zählung des § 4 JournG ist es eine **Analogie**. Der Aufrufer zählt `jahre` zu diesem Stichtag; das Modell rechnet ihn nicht aus.

## Befunde

* **Der Insolvenzverwalter ist an eine längere vereinbarte Frist nicht gebunden** (`laengere_vereinbarung_bindet_verwalter_nicht`,
  `insolvenzverwalter_beispiel`, nach der Lesart aus „vereinbarten kürzeren“ in § 25 Abs 1 IO; ebenso der Obersatz des OGH zu
  § 25 Abs 1 KO, SZ 51/186, hier als **Analogie**): Bei drei Dienstjahren und sechs
  vereinbarten Monaten sind es für ihn drei, ohne Auflassung der Unternehmung; wird sie aufgelassen, sind es sechs (§ 10,
  `insolvenzverwalter_beispiel`).
* **Von der Zählung des § 4 hängt die gesetzliche Frist des § 4 genau zwischen dem fünften und dem vierzehnten vollendeten Jahr ab**
  (`feststehend_none_gdw`).

* **Die gesetzliche Kündigungsfrist des § 4 wächst (nach der Lesart des Modells) um höchstens einen Monat pro Dienstjahr und ist nie kürzer als drei, nie länger als
  zwölf Monate** (eine längere Vereinbarung bleibt möglich, `massgeblicheFrist`; die Zählung ist eine Lesart, siehe oben)
  (`kuendigungsfrist_grenzen`, `kuendigungsfrist_monoton`, `kuendigungsfrist_schritt`, jeweils für alle Dienstjahre): Der letzte
  Wert, der noch bei drei Monaten liegt, ist das vierte vollendete Jahr, der erste mit vier das fünfte
  (`kuendigungsfrist_sprung_fuenf`); die Höchstfrist von zwölf Monaten erreicht das 13. vollendete Jahr
  (`kuendigungsfrist_hoechstfrist`).
* **Das gesetzliche Mindestausmaß des Urlaubs springt am Tag nach dem zehnten Jahrestag** (`urlaub_grenze_zehn_jahre`, `urlaub_mindestwerte`): Am zehnten Jahrestag des
  Eintritts selbst sind es mindestens 30 Werktage, am Tag danach mindestens 39 (Lesart der Randzählung, siehe oben); mehr kann vereinbart sein.
* **Bei Auflassung verdrängt die längere Frist die Mindestfrist** (`auflassung_mindestens_sechs`, `auflassung_laengere_gilt`):
  Wer nach § 4 zwölf Monate hat, bekommt nicht nur sechs.
* **Eine vereinbarte kürzere Frist ist unwirksam, eine längere wirksam** (`vereinbarung_kuerzer_unwirksam`,
  `vereinbarung_laenger_gilt`).
* **Ein feststehend fehlendes Merkmal entscheidet gegen eine offene Wertung** (`geltung_nein_trotz_offen`); auch Abs 2 verlangt die Betrauung mit Text oder Bild (`geltung_rundfunk_ohne_text_oder_bild`).

## Nicht modelliert

* Der Kündigungstermin: § 4 JournG nennt keinen; nach RS0112496 gilt bei Auflassung § 20 Abs 2 AngG (Termin zum Quartal oder
  Monatsletzten); er ist nicht Gegenstand dieses Pakets. Auch Beginn und Ende der Frist werden nicht berechnet.
* Der Bezug der Redakteure während der Kündigungsfrist und der Verweis des § 3 auf das Urlaubsrecht von 1976 (dazu `UrlG`).
* Von § 25 IO ist nur die Frist des Verwalters modelliert (`fristInsolvenzverwalter`), nicht die Zeiträume der Z 1 bis 3, der Austritt, die
  Abs 1a bis 4 und der Schadenersatz; `fristNachAnlass` rechnet die Fristen außerhalb dieses Sonderrechts. RS0063083 sagt nur, dass die
  Konkurseröffnung keine Auflassung im Sinn des § 10 ist.
* Die Wertung, wann eine Tätigkeit bloß Nebenbeschäftigung ist, wann eine Unternehmung eine Zeitungsunternehmung ist, und die
  Auslegung von „sinngemäß“ in Abs 2.
* § 2 JournG (schriftliche Bescheinigung des Arbeitsvertrags, Inhalt Z 1 bis 5): siehe `JournG.Arbeitsvertrag`; § 15 (Anwendung auf Altverträge).
* § 13 (soweit das JournG nichts anderes bestimmt, bleiben die übrigen Vorschriften über das Dienstverhältnis unberührt) und § 24
  (Inkrafttreten, Vollziehung): nicht eigens modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1, 3, 4, 10, 14 JournG, § 25 Abs 1 IO, OGH RS0063083, RS0112496 | `kuendigungsfrist_grenzen`, `kuendigungsfrist_monoton`, `urlaub_grenze_zehn_jahre`, `konkurs_keine_auflassung`, `laengere_vereinbarung_bindet_verwalter_nicht`

namespace AustrianLawLean.JournG.Kuendigung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## § 1: Geltungsbereich -/

/-- Tatsachen und Wertungen zu § 1 JournG. Keine Voreinstellungen: Der Aufrufer legt jede Angabe fest. -/
structure Beschaeftigung where
  /-- § 1 Abs 1: Mitarbeiter einer Zeitungsunternehmung (Tatsache; Rechtssatz RS0063021). -/
  zeitungsunternehmung : Bool
  /-- § 1 Abs 1: mit der Verfassung des Textes oder der Zeichnung von Bildern betraut. -/
  textOderBild : Bool
  /-- § 1 Abs 1: mit festen Bezügen angestellt. -/
  festeBezuege : Bool
  /-- § 1 Abs 1: Tätigkeit „nicht bloß als Nebenbeschäftigung“ ausgeübt (Wertung; `ja` heißt: keine bloße
      Nebenbeschäftigung). -/
  hauptberuflich : Wertung
  /-- § 1 Abs 2: Nachrichtenagentur, Rundfunk- oder Filmunternehmung (statt Zeitungsunternehmung). -/
  andereMediumsunternehmung : Bool
  /-- § 1 Abs 2: mit Text oder Bild über aktuelles Tagesgeschehen betraut (Wertung). -/
  aktuellesTagesgeschehen : Wertung
  deriving Repr

open Wertung in
/-- § 1 Abs 1: gilt das Gesetz unmittelbar für den Mitarbeiter einer Zeitungsunternehmung? Kleene-Verknüpfung der
    Tatsachen mit der Wertung `hauptberuflich`. -/
def geltungAbs1 (b : Beschaeftigung) : Wertung :=
  Wertung.und (Wertung.ofBool (b.zeitungsunternehmung && b.textOderBild && b.festeBezuege)) b.hauptberuflich

open Wertung in
/-- § 1 Abs 2: gilt das Gesetz „sinngemäß“ für Nachrichtenagentur, Rundfunk oder Film? Ob „sinngemäß“ eine Einschränkung
    bedeutet, ist offen und nicht modelliert; das Ergebnis `ja` heißt: die Voraussetzungen des Abs 2 liegen vor. -/
def geltungAbs2 (b : Beschaeftigung) : Wertung :=
  Wertung.und (Wertung.ofBool (b.andereMediumsunternehmung && b.textOderBild && b.festeBezuege)) (Wertung.und b.aktuellesTagesgeschehen b.hauptberuflich)

open Wertung in
/-- § 1 Abs 1 oder Abs 2: Das Gesetz gilt (unmittelbar oder sinngemäß). -/
def geltung (b : Beschaeftigung) : Wertung :=
  Wertung.oder (geltungAbs1 b) (geltungAbs2 b)

/-- Beispiel: festangestellte Redakteurin einer Tageszeitung, hauptberuflich. -/
def musterRedakteur : Beschaeftigung :=
  { zeitungsunternehmung := true, textOderBild := true, festeBezuege := true, hauptberuflich := .ja,
    andereMediumsunternehmung := false, aktuellesTagesgeschehen := .nein }

/-- Nicht-Leerheit: Das Gesetz gilt für die festangestellte Redakteurin (`ja`). -/
theorem geltung_muster : geltung musterRedakteur = .ja := by decide

/-- Eine Mitarbeiterin der Zeitung ohne feste Bezüge fällt feststehend nicht unter Abs 1, auch wenn die Wertung offen ist:
    Abs 2 scheidet für die Zeitungsunternehmung aus, also `nein` (Ergebnis nicht `offen`). -/
theorem geltung_nein_trotz_offen :
    geltung { musterRedakteur with festeBezuege := false, hauptberuflich := .offen } = .nein := by decide

/-- Ohne die Entscheidung über „Nebenbeschäftigung“ bleibt das Ergebnis `offen`, nicht `ja` und nicht `nein`. -/
theorem geltung_offen_bei_nebenbeschaeftigung :
    geltung { musterRedakteur with hauptberuflich := .offen } = .offen := by decide

/-- Ohne Betrauung mit Text oder Bild greift auch Abs 2 nicht (`nein`). -/
theorem geltung_rundfunk_ohne_text_oder_bild :
    geltung { zeitungsunternehmung := false, textOderBild := false, festeBezuege := true, hauptberuflich := .ja,
              andereMediumsunternehmung := true, aktuellesTagesgeschehen := .ja } = .nein := by decide

/-- Eine Rundfunkjournalistin mit festen Bezügen, hauptberuflich und mit Tagesgeschehen: Abs 2 greift (`ja`). -/
theorem geltung_rundfunk :
    geltung { zeitungsunternehmung := false, textOderBild := true, festeBezuege := true, hauptberuflich := .ja,
              andereMediumsunternehmung := true, aktuellesTagesgeschehen := .ja } = .ja := by decide

/-- Eine bloße Nebenbeschäftigung (`nein`) schließt das Gesetz aus. -/
theorem geltung_nebenbeschaeftigung_nein :
    geltung { musterRedakteur with hauptberuflich := .nein } = .nein := by decide

/-! ## § 3: Urlaub -/

/-- § 3 JournG: gesetzliches **Mindest**ausmaß des Urlaubs in Werktagen am `stichtag` bei Eintritt am `eintritt`: mindestens 30 Werktage, nach mehr als
    zehnjähriger Dauer des Arbeitsverhältnisses mindestens 39 Werktage (das Gesetz sagt „mindestens“; ein Höchstwert folgt daraus nicht). Mehr als zehn Jahre: Der Stichtag liegt nach dem zehnten
    Jahrestag des Eintritts (`Datum.plusJahre`, Klemmregel am 29. Februar). Wahl des Stichtags und Randzählung: **Lesart**. -/
def urlaubMindestWerktage (eintritt stichtag : Datum) : Nat :=
  if Datum.lt (Datum.plusJahre eintritt 10) stichtag then 39 else 30

/-- Das gesetzliche Mindestausmaß ist 30 Werktage, nach mehr als zehn Jahren 39: Es ist nie kleiner als 30 und eines von diesen beiden Mindestwerten; **kein Höchstwert** des
    Urlaubs (§ 3 sagt „mindestens“). -/
theorem urlaub_mindestwerte (e s : Datum) : 30 ≤ urlaubMindestWerktage e s ∧ (urlaubMindestWerktage e s = 30 ∨ urlaubMindestWerktage e s = 39) := by
  unfold urlaubMindestWerktage; split <;> omega

/-- Grenze (Lesart der Randzählung): Am zehnten Jahrestag (1. 3. 2024 bei Eintritt am 1. 3. 2014) sind es mindestens 30 Werktage, am Tag danach mindestens 39. -/
theorem urlaub_grenze_zehn_jahre :
    urlaubMindestWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 1⟩ = 30 ∧ urlaubMindestWerktage ⟨2014, 3, 1⟩ ⟨2024, 3, 2⟩ = 39 := by decide

/-- Beispiel: Wer zum 1. 3. 2020 eingetreten ist, hat 2026 noch mindestens 30 Werktage. -/
theorem urlaub_beispiel_kurz : urlaubMindestWerktage ⟨2020, 3, 1⟩ ⟨2026, 12, 13⟩ = 30 := by decide

/-! ## § 4: Kündigungsfrist -/

/-- § 4 JournG: gesetzliche Mindestkündigungsfrist in Monaten bei `jahre` vollendeten Jahren ununterbrochener Dauer.
    **Lesart** (Dateikopf): vier Monate ab dem fünften vollendeten Jahr, dann je Jahr ein Monat mehr, höchstens zwölf. -/
def kuendigungsfristMonate (jahre : Nat) : Nat :=
  if jahre < 5 then 3 else min 12 (jahre - 1)

/-- § 4: nie unter drei, nie über zwölf Monate (für alle Dienstjahre). -/
theorem kuendigungsfrist_grenzen (j : Nat) : 3 ≤ kuendigungsfristMonate j ∧ kuendigungsfristMonate j ≤ 12 := by
  unfold kuendigungsfristMonate; split <;> omega

/-- § 4: Mit jedem Dienstjahr nie kürzer (für alle Dienstjahre). -/
theorem kuendigungsfrist_monoton (j : Nat) : kuendigungsfristMonate j ≤ kuendigungsfristMonate (j + 1) := by
  unfold kuendigungsfristMonate; split <;> split <;> omega

/-- § 4: „mit jedem Jahre um einen Monat“: höchstens ein Monat mehr je Dienstjahr (für alle Dienstjahre). -/
theorem kuendigungsfrist_schritt (j : Nat) : kuendigungsfristMonate (j + 1) ≤ kuendigungsfristMonate j + 1 := by
  unfold kuendigungsfristMonate; split <;> split <;> omega

/-- Grenze (nach der Lesart des Modells, siehe `kuendigungsfristMonateSpaet` für die andere): Nach vier vollendeten Jahren noch drei Monate, nach fünf vier Monate. -/
theorem kuendigungsfrist_sprung_fuenf : kuendigungsfristMonate 4 = 3 ∧ kuendigungsfristMonate 5 = 4 := by decide

/-- Grenze: Nach zwölf vollendeten Jahren elf Monate, ab 13 Jahren das Höchstausmaß von zwölf Monaten (auch danach). -/
theorem kuendigungsfrist_hoechstfrist :
    kuendigungsfristMonate 12 = 11 ∧ kuendigungsfristMonate 13 = 12 ∧ kuendigungsfristMonate 14 = 12 ∧
    kuendigungsfristMonate 40 = 12 := by decide

/-- Ab dem 13. vollendeten Jahr ist die Frist unverändert zwölf Monate (für alle Dienstjahre ab 13). -/
theorem kuendigungsfrist_ab_13 (j : Nat) (h : 13 ≤ j) : kuendigungsfristMonate j = 12 := by
  unfold kuendigungsfristMonate; split <;> omega

/-- Die andere Lesart des § 4 (nicht die des Modells, nur zum Vergleich): Die erste Erhöhung tritt erst nach dem sechsten vollendeten
    Jahr ein, also drei Monate bis einschließlich fünf vollendete Jahre, dann je Jahr ein Monat mehr, höchstens zwölf. -/
def kuendigungsfristMonateSpaet (jahre : Nat) : Nat :=
  if jahre < 6 then 3 else min 12 (jahre - 2)

/-- **Lesarten der Zählung, Unterschied am Beispiel:** Bei fünf vollendeten Jahren gibt das Modell vier Monate, die andere Lesart drei;
    bei sieben sechs gegen fünf; bei 13 zwölf gegen elf; ab 14 beide zwölf. -/
theorem lesarten_zaehlung :
    kuendigungsfristMonate 5 = 4 ∧ kuendigungsfristMonateSpaet 5 = 3 ∧
    kuendigungsfristMonate 7 = 6 ∧ kuendigungsfristMonateSpaet 7 = 5 ∧
    kuendigungsfristMonate 13 = 12 ∧ kuendigungsfristMonateSpaet 13 = 11 ∧
    kuendigungsfristMonate 14 = 12 ∧ kuendigungsfristMonateSpaet 14 = 12 := by decide

/-- **Satz (die Lesarten liegen höchstens einen Monat auseinander):** Für jede Zahl vollendeter Jahre ist die Frist nach der Lesart des
    Modells nie kürzer als nach der anderen und höchstens einen Monat länger. -/
theorem lesarten_hoechstens_ein_monat (j : Nat) :
    kuendigungsfristMonateSpaet j ≤ kuendigungsfristMonate j ∧ kuendigungsfristMonate j ≤ kuendigungsfristMonateSpaet j + 1 := by
  unfold kuendigungsfristMonate kuendigungsfristMonateSpaet; split <;> split <;> omega

/-- § 4: Die Frist in Monaten, soweit sie von der Zählung nicht abhängt: `some`, wenn beide Zählungen gleich ausgehen, sonst `none`
    (der Wortlaut entscheidet die Zählung nicht). -/
def kuendigungsfristFeststehend (jahre : Nat) : Option Nat :=
  if kuendigungsfristMonate jahre = kuendigungsfristMonateSpaet jahre then some (kuendigungsfristMonate jahre) else none

/-- **Satz (wann die Zählung entscheidet):** Die Frist steht genau dann nicht fest, wenn mindestens fünf und weniger als vierzehn Jahre
    vollendet sind. -/
theorem feststehend_none_gdw (j : Nat) : kuendigungsfristFeststehend j = none ↔ 5 ≤ j ∧ j < 14 := by
  unfold kuendigungsfristFeststehend
  have h : kuendigungsfristMonate j = kuendigungsfristMonateSpaet j ↔ ¬ (5 ≤ j ∧ j < 14) := by
    unfold kuendigungsfristMonate kuendigungsfristMonateSpaet; split <;> split <;> omega
  by_cases e : kuendigungsfristMonate j = kuendigungsfristMonateSpaet j
  · simp [e, h.1 e]
  · have : 5 ≤ j ∧ j < 14 := Decidable.byContradiction fun n => e (h.2 n)
    simp [e, this]

/-- An den Rändern: nach vier Jahren drei Monate, nach fünf und dreizehn Jahren nicht feststehend, nach vierzehn zwölf. -/
theorem kuendigungsfrist_feststehend_beispiele :
    kuendigungsfristFeststehend 4 = some 3 ∧ kuendigungsfristFeststehend 5 = none ∧ kuendigungsfristFeststehend 13 = none ∧
    kuendigungsfristFeststehend 14 = some 12 := by decide

/-! ## § 10 und § 14: Auflassung und Unabdingbarkeit -/

/-- § 14 JournG (Günstigkeit, **Lesart**; das Modell unterscheidet nicht, wer kündigt: es gibt die Frist des Arbeitgebers
    wieder, für die Kündigung durch den Redakteur ist die Richtung des Günstigkeitsvergleichs nicht modelliert): Maßgeblich ist die längere von vereinbarter und gesetzlicher Frist; eine kürzere
    Vereinbarung ist unwirksam. -/
def massgeblicheFrist (vereinbart gesetzlich : Nat) : Nat := max vereinbart gesetzlich

/-- § 14 (Günstigkeitsvergleich, **Lesart**; gesetzlich 4 Monate nach der Lesart des Modells bei fünf vollendeten Jahren): Eine kürzere Vereinbarung ändert nichts (hier: Vereinbarung 1 Monat bei gesetzlich 4). -/
theorem vereinbarung_kuerzer_unwirksam : massgeblicheFrist 1 (kuendigungsfristMonate 5) = 4 := by decide

/-- § 14: Eine längere Vereinbarung gilt (6 Monate bei gesetzlich 4). -/
theorem vereinbarung_laenger_gilt : massgeblicheFrist 6 (kuendigungsfristMonate 5) = 6 := by decide

/-- § 14: Die maßgebliche Frist ist nie kürzer als die gesetzliche und nie kürzer als die vereinbarte (für alle Werte). -/
theorem massgeblich_mindestens (v g : Nat) : g ≤ massgeblicheFrist v g ∧ v ≤ massgeblicheFrist v g := by
  unfold massgeblicheFrist; omega

/-- § 10 JournG: Kündigungsfrist in Monaten bei Auflassung der Zeitungsunternehmung: mindestens sechs Monate, aber nie
    weniger als die Frist nach § 4 (bei `jahre` vollendeten Jahren) oder die vereinbarte. -/
def kuendigungsfristAuflassung (vereinbart jahre : Nat) : Nat :=
  max 6 (massgeblicheFrist vereinbart (kuendigungsfristMonate jahre))

/-- § 10: Mindestens sechs Monate (für alle Vereinbarungen und Dienstjahre). -/
theorem auflassung_mindestens_sechs (v j : Nat) : 6 ≤ kuendigungsfristAuflassung v j := by
  unfold kuendigungsfristAuflassung; omega

/-- § 10: Die längere Frist nach § 4 oder Vertrag gilt, wenn sie über sechs Monaten liegt (für alle Werte). -/
theorem auflassung_laengere_gilt (v j : Nat) (h : 6 ≤ massgeblicheFrist v (kuendigungsfristMonate j)) :
    kuendigungsfristAuflassung v j = massgeblicheFrist v (kuendigungsfristMonate j) := by
  unfold kuendigungsfristAuflassung; omega

/-- Beispiele zu § 10 (die gesetzlichen Fristen nach der Lesart des Modells zu § 4 und der Günstigkeitsvergleich nach § 14 sind Lesarten): Nach drei Jahren (gesetzlich 3 Monate, nichts vereinbart) sechs Monate; nach 13 Jahren (zwölf Monate)
    bleibt es bei zwölf; bei vereinbarten acht Monaten und fünf Jahren acht. -/
theorem auflassung_beispiele :
    kuendigungsfristAuflassung 0 3 = 6 ∧ kuendigungsfristAuflassung 0 13 = 12 ∧ kuendigungsfristAuflassung 8 5 = 8 := by decide

/-! ## Rechtsprechung: Auflassung und Konkurs -/

/-- Anlass der Kündigung durch die Zeitungsunternehmung (Eingabe für die Frist). -/
inductive Anlass where
  /-- Die Zeitungsunternehmung wird aufgelassen (§ 10 JournG). -/
  | auflassung
  /-- Der Konkurs ist eröffnet; nach RS0063083 keine Auflassung im Sinn des § 10. -/
  | konkurseroeffnung
  /-- Jeder andere Anlass. -/
  | sonstiger
  deriving DecidableEq, Repr

/-- Kündigungsfrist des Arbeitgebers in Monaten außerhalb des § 25 Abs 1 IO: bei `auflassung` § 10, sonst § 4 samt Vereinbarung (§ 14). Bei `konkurseroeffnung` rechnet das Modell nur, dass § 10 nicht gilt (RS0063083);
    für die Lösung durch den Insolvenzverwalter nach § 25 Abs 1 IO siehe `fristInsolvenzverwalter`. -/
def fristNachAnlass (a : Anlass) (vereinbart jahre : Nat) : Nat :=
  match a with
  | .auflassung => kuendigungsfristAuflassung vereinbart jahre
  | .konkurseroeffnung => massgeblicheFrist vereinbart (kuendigungsfristMonate jahre)
  | .sonstiger => massgeblicheFrist vereinbart (kuendigungsfristMonate jahre)

/-- Anwendung von RS0063083 (»Die Eröffnung des Konkurses ist nicht als Auflösung des Unternehmens im Sinne des § 10 JournG anzusehen.«; `konkurseroeffnung` und `sonstiger`
    rechnen absichtlich gleich: der Rechtssatz sagt nur, was keine Auflassung ist): Im Modell gilt nach Konkurseröffnung die Frist nach § 4 samt Vereinbarung (bei drei Dienstjahren drei Monate),
    nicht die Mindestfrist des § 10 (bei Auflassung sechs Monate). Der Satz sagt nichts über Sonderregeln des Insolvenzrechts. -/
theorem konkurs_keine_auflassung :
    fristNachAnlass .konkurseroeffnung 0 3 = 3 ∧ fristNachAnlass .auflassung 0 3 = 6 := by decide

/-! ## Kündigung durch den Insolvenzverwalter (§ 25 Abs 1 IO) -/

/-- Gesetzliche Frist in Monaten für die Kündigung durch den Verwalter: § 4 JournG; wird die Zeitungsunternehmung aufgelassen (etwa
    durch Schließung), mindestens sechs Monate (§ 10 JournG). Die Eröffnung des Verfahrens allein ist keine Auflassung (RS0063083). -/
def gesetzlicheFristVerwalter (aufgelassen : Bool) (jahre : Nat) : Nat :=
  if aufgelassen then max 6 (kuendigungsfristMonate jahre) else kuendigungsfristMonate jahre

/-- § 25 Abs 1 IO: Kündigungsfrist in Monaten, die der Insolvenzverwalter einzuhalten hat, wenn er ein angetretenes Arbeitsverhältnis
    in einem der Zeiträume der Z 1 bis 3 löst: „unter Einhaltung der gesetzlichen, kollektivvertraglichen oder der zulässigerweise
    vereinbarten kürzeren Kündigungsfrist“. Gesetzlich ist `gesetzlicheFristVerwalter` (`aufgelassen`: die Zeitungsunternehmung wird
    aufgelassen), eine längere kollektivvertragliche geht vor. Eine vereinbarte Frist zählt nur, wenn sie kürzer ist, und nie unter der
    gesetzlichen (§ 14 JournG). Liegt sie unter einer längeren kollektivvertraglichen, gilt sie nur, wenn die Abweichung zulässig ist
    (`abweichungZulaessig`, § 3 Abs 1 ArbVG: Der Kollektivvertrag schließt sie nicht aus und sie ist günstiger oder betrifft eine dort
    nicht geregelte Angelegenheit); ist das offen, ist es die Frist auch (`none`). Eine **längere** vereinbarte Frist bindet den
    Verwalter nicht (**Lesart** aus „kürzeren“; ebenso der Obersatz des OGH zu § 25 Abs 1 KO, 4 Ob 88, 89/78, SZ 51/186,
    hier als **Analogie**). Ob der Fall unter § 25 Abs 1 IO fällt (angetreten, Zeitraum), stellt der Aufrufer
    fest; `jahre` zählt er zum Stichtag nach RS0134935 (**Analogie**). -/
def fristInsolvenzverwalter (aufgelassen : Bool) (kollektiv vereinbart : Option Nat) (abweichungZulaessig : Wertung) (jahre : Nat) :
    Option Nat :=
  let gesetzlich := gesetzlicheFristVerwalter aufgelassen jahre
  let basis := max gesetzlich (kollektiv.getD 0)
  match vereinbart with
  | none => some basis
  | some v =>
    if basis ≤ max v gesetzlich then some basis
    else match abweichungZulaessig with
      | .ja => some (max v gesetzlich)
      | .nein => some basis
      | .offen => none

/-- **Satz:** Eine Frist des Verwalters liegt nie unter der gesetzlichen und nie über der längeren von gesetzlicher und
    kollektivvertraglicher. -/
theorem insolvenzverwalter_grenzen (a : Bool) (k v : Option Nat) (w : Wertung) (j r : Nat)
    (h : fristInsolvenzverwalter a k v w j = some r) :
    gesetzlicheFristVerwalter a j ≤ r ∧ r ≤ max (gesetzlicheFristVerwalter a j) (k.getD 0) := by
  unfold fristInsolvenzverwalter at h
  cases v with
  | none => simp only [Option.some.injEq] at h; omega
  | some v =>
    dsimp only at h
    split at h
    · simp only [Option.some.injEq] at h; omega
    · cases w <;> simp at h <;> omega

/-- **Satz (längere Vereinbarung wirkt nicht):** Ohne Kollektivvertrag hat der Verwalter bei jeder Vereinbarung, die nicht kürzer als die
    gesetzliche Frist ist, genau die gesetzliche Frist einzuhalten. -/
theorem laengere_vereinbarung_bindet_verwalter_nicht (a : Bool) (v j : Nat) (w : Wertung)
    (h : gesetzlicheFristVerwalter a j ≤ v) :
    fristInsolvenzverwalter a none (some v) w j = some (gesetzlicheFristVerwalter a j) := by
  unfold fristInsolvenzverwalter
  have : max (gesetzlicheFristVerwalter a j) ((none : Option Nat).getD 0) ≤ max v (gesetzlicheFristVerwalter a j) := by
    simp only [Option.getD_none]; omega
  simp only [this, ite_true]
  simp

/-- Beispiele, jeweils drei Dienstjahre: sechs Monate vereinbart: außerhalb des § 25 Abs 1 IO sechs, für den Verwalter drei; mit vier
    Monaten im Kollektivvertrag vier; bei Auflassung sechs (§ 10). Kollektivvertrag vier, vereinbart drei: drei, wenn die Abweichung
    zulässig ist, sonst vier, sonst offen. Eine Vereinbarung unter § 4 wirkt nicht. -/
theorem insolvenzverwalter_beispiel :
    fristNachAnlass .sonstiger 6 3 = 6 ∧ fristInsolvenzverwalter false none (some 6) .offen 3 = some 3 ∧
    fristInsolvenzverwalter false (some 4) (some 6) .offen 3 = some 4 ∧
    fristInsolvenzverwalter true none none .offen 3 = some 6 ∧
    fristInsolvenzverwalter false (some 4) (some 3) .ja 3 = some 3 ∧
    fristInsolvenzverwalter false (some 4) (some 3) .nein 3 = some 4 ∧
    fristInsolvenzverwalter false (some 4) (some 3) .offen 3 = none ∧
    fristInsolvenzverwalter false none (some 1) .ja 3 = some 3 ∧
    fristInsolvenzverwalter false none none .offen 9 = some 8 ∧ fristInsolvenzverwalter true none none .offen 9 = some 8 := by decide

/-- Die Frist bei Konkurseröffnung ist nie länger als bei Auflassung (für alle Eingaben). -/
theorem konkurs_hoechstens_auflassung (v j : Nat) :
    fristNachAnlass .konkurseroeffnung v j ≤ fristNachAnlass .auflassung v j := by
  simp only [fristNachAnlass, kuendigungsfristAuflassung]; omega

end AustrianLawLean.JournG.Kuendigung
