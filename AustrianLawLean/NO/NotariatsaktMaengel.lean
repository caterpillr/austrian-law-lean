import AustrianLawLean.NO.Wirkungskreis
import AustrianLawLean.NO.NotariatsaktAufnahme
import AustrianLawLean.NO.NotariatsaktZeugen
import AustrianLawLean.NO.NotariatsaktSprache
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notariatsakt: Welche Mängel nehmen die Kraft einer öffentlichen Urkunde (§§ 66, 68 NO)

Was muss im Notariatsakt stehen, wer muss wie unterschreiben, und verliert der Akt bei einem Fehler die Kraft einer öffentlichen Urkunde? Und was heißt das für das Geschäft?

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, Notariatsordnung (NO, Gesetzesnummer `10001677`): § 66 (`NOR40015715`), § 68 (`NOR40263747`); frühere Fassung von § 68 `NOR40244396` (1. 7. 2022 bis 31. 7. 2024).

Zitate:
* **§ 66 NO:**
  * § 66 Satz 1: „Ein Notariatsact, welcher mit Außerachtlassung der in den §§.“
  * § 66 Satz 2: „54 bis 65 gebotenen Förmlichkeiten und Vorsichten aufgenommen worden ist, hat nicht die Kraft einer öffentlichen Urkunde.“
* **§ 68 NO:**
  * § 68 Abs 1 Satz 1: „Jeder Notariatsact muß bei Verlust der Kraft einer öffentlichen Urkunde enthalten:“
  * § 68 Abs 1 lit a: „den Ort, dann Jahr, Monat und Tag der stattgehabten Verhandlung;“
  * § 68 Abs 1 lit b Satz 1: „den Vor- und Familiennamen, sowie den Amtssitz des Notars, und falls ein zweiter Notar zugegen war (§.“
  * § 68 Abs 1 lit b Satz 2: „56, zweiter Absatz), auch des letzteren;“
  * § 68 Abs 1 lit c: „den Vor- und Familiennamen der Parteien und der etwa beigezogenen Acts- und Identitätszeugen, Vertrauenspersonen und Dolmetsche; (Anm.: lit. d aufgehoben durch dRGBl. I S 87/1942)“
  * § 68 Abs 1 lit e: „den Inhalt des Geschäftes unter Hinweis auf die allfälligen Vollmachten oder andere Beilagen, sofern diese nicht angeheftet sind (§ 48 Abs. 2);“
  * § 68 Abs 1 lit f: „am Schluss die Anführung, dass der Notariatsakt den Parteien vorgelesen wurde und allfällige nicht oder schwer vorlesbare Beilagen, sofern deren Vorlesung erforderlich wäre, den Parteien im Einzelnen zur Durchsicht vorgelegt wurden, oder die Bezeichnung derjenigen Förmlichkeiten, durch welche nach den Bestimmungen dieses Gesetzes die Vorlesung ersetzt wurde, und die Anführung der Genehmigung des Notariatsaktes durch die Parteien;“
  * § 68 Abs 1 lit g Satz 1: „die Unterschrift der Parteien sowie, wenn die Zuziehung von Zeugen, Vertrauenspersonen oder Dolmetschern nach den Bestimmungen dieses Gesetzes notwendig ist, auch von diesen Personen.“
  * § 68 Abs 1 lit g Satz 2: „Identitätszeugen können ihre Unterschriften entweder am Schluss der Urkunde oder nach der Anführung über die Bestätigung der Identität beisetzen.“
  * § 68 Abs 1 lit g Satz 3: „Wird der Notariatsakt auf Papier errichtet, so sind alle notwendigen Unterschriften auf Papier beizusetzen (§ 47 Abs. 2), wird der Notariatsakt elektronisch errichtet, so sind alle notwendigen Unterschriften in elektronischer Form beizufügen (§ 47 Abs. 3), dies ausgenommen den in § 69b Abs. 4a geregelten Fall.“
  * § 68 Abs 1 lit g Satz 4: „Der Notariatsakt kann nur dann elektronisch errichtet werden, wenn alle Personen, die ihn zu unterfertigen haben, elektronische Signaturen (Art. 3 Z 10 eIDAS-VO) verwenden.“
  * § 68 Abs 1 lit g Satz 5: „Kann eine Partei oder ein Zeuge nicht schreiben, so müssen sie bei der Fertigung auf Papier ihr Handzeichen beifügen und es muss im ersten Falle der Name der Partei von einem Zeugen oder dem zweiten Notar, im zweiten Falle der Name des schreibunkundigen Zeugen von dem zweiten Zeugen beigesetzt werden.“
  * § 68 Abs 1 lit g Satz 6: „Kann eine Partei auch ein Handzeichen nicht beifügen, so muss das entgegenstehende Hindernis ausdrücklich angeführt und von den Aktszeugen besonders bestätigt werden.“
  * § 68 Abs 1 lit h: „wird der Notariatsakt auf Papier errichtet, die Unterschrift des Notars auf Papier unter Beidrückung seines Amtssiegels (§ 47 Abs. 2); wird der Notariatsakt elektronisch errichtet, die elektronische Beurkundungssignatur des Notars (§ 47 Abs. 3), nachdem alle anderen Unterschriften bereits beigesetzt worden sind; im Fall des § 56 Abs. 2 die Amtsunterschriften beziehungsweise die elektronischen Beurkundungssignaturen beider Notare.“
  * § 68 Abs 2 Satz 1: „Der Notar hat außerdem im Akt die Anschrift der Parteien, Akts- und Identitätszeugen, Vertrauenspersonen und Dolmetscher nach Angabe oder eigener Kenntnis anzuführen und ferner anzugeben, ob er diese Personen kennt oder auf welche Art ihm ihre Identität bestätigt worden ist.“
  * § 68 Abs 2 Satz 2: „Wird im Notariatsakt auch das Geburtsdatum der Partei beurkundet, so hat der Notar anzugeben, ob ihm dieses bekannt oder auf welche Art es ihm bestätigt worden ist.“
  * § 68 Abs 2 Satz 3: „Gegebenenfalls ist im Akt ferner anzuführen, dass er in elektronischer Form errichtet wird.“
  * § 68 Abs 2 Satz 4: „Ein Verstoß gegen diese Bestimmungen benimmt jedoch dem Akt nicht die Eigenschaft einer öffentlichen Urkunde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: ‚NO §66‘ (1 Treffer), ‚§68‘ (6 Treffer, alle gelesen), VwGH: ‚NO §68‘ (1 Treffer). Volltextsuche ‚Notariatsakt Formmangel‘ (54 Treffer, nicht alle gelesen; aus der Liste nicht eingeordnet). Gelesen im Volltext: 6 Ob 167/17b, 2 Ob 13/18b, 6 Ob 49/11s. VfGH und BVwG: Volltextsuchen ohne Treffer.

* §§ 66, 68, OGH **RS0131957** (`ECLI:AT:OGH0002:2018:RS0131957`, 6Ob167/17b): »Die Verletzung der Unterschrifts­reihen­folge des § 68 NO führt nicht zum Solennitätsverlust iSd § 66 NO.« Einordnung: Die Reihenfolge der Unterschriften ist kein Eintrag der Liste in `fehlend68`.
* § 68 Abs 1 lit e und f, OGH **RS0132337** (`ECLI:AT:OGH0002:2018:RS0132337`, 2Ob13/18b): »Vielmehr muss eine Urkunde, der erst der Inhalt des Geschäfts zu entnehmen ist, nach § 68 Abs 1 lit e und f NO zum Bestandteil des Notariatsakts gemacht und als solcher verlesen werden, auch wenn sie als „Beilage“ bezeichnet wird.« Einordnung: Ob der Inhalt angegeben ist, ist Eingabe.
* § 68 Abs 1 lit e, OGH **RS0132336** (`ECLI:AT:OGH0002:2018:RS0132336`, 2Ob13/18b): bei der Schenkung ohne wirkliche Übergabe und der Stiftungswidmung gehören auch die geschenkten beziehungsweise gewidmeten Sachen zum Inhalt. Einordnung: in der Eingabe zum Inhalt mitzudenken.
* § 68, OGH **RS0070805** (`ECLI:AT:OGH0002:1969:RS0070805`, 5Ob346/68): »Die Solennisierung einer Privaturkunde ersetzt die Errichtung eines Notariatsaktes.« Einordnung: betrifft § 54, dort gerechnet.
* § 66, VwGH 92/16/0102 (17. Februar 1994), im Volltext in 6 Ob 167/17b wiedergegeben: Ein Notariatsakt ohne die Kraft einer öffentlichen Urkunde ist kein formgültiger Vertrag, wo das Gesetz einen Notariatsakt verlangt. Einordnung: so gerechnet in `formgueltig66`.
* § 68 Abs 1 lit e und f, OGH 2 Ob 13/18b: Fehlen diese Voraussetzungen, ist der Notariatsakt wie im Fall des § 66 ungültig. Einordnung: in `formgueltig66`.
* § 68, OGH RS0015396 (1920, zu § 580 ABGB) und RS0026429 (1957, Prüfpflicht des Notars beim Pfandbestellungsakt) ordnen die Formmängel nicht; nicht eingeordnet.

## Spannungen

**Wortlautfragen:**
* § 66 verweist auf die §§ 54 bis 65; die §§ 58 bis 65 enthalten auch Ablaufregeln (Belehrung, Reihenfolge). Welche Verstöße ‚Förmlichkeiten und Vorsichten‘ sind, ist Sache der Gerichte. `verletzt54bis65` liest jedes in den §§ 54 bis 65 gerechnete Erfordernis als Förmlichkeit (Lesart); `urkundenkraft66` nimmt die Verletzung als Wertung. § 52 liegt außerhalb der genannten Paragraphen (RS0134012) und zählt nicht.
* § 68 Abs 1 lit g sagt, Identitätszeugen ‚können‘ am Schluss oder nach der Anführung unterschreiben; die Nennung von Vertrauenspersonen und Dolmetschern in der Unterschrift knüpft an die Notwendigkeit der Zuziehung.

## Befunde

* **Ein Verstoß gegen §§ 54 bis 65 oder ein fehlender Inhalt nach § 68 Abs 1** nimmt die Kraft einer öffentlichen Urkunde, ein Verstoß gegen § 68 Abs 2 oder die Angaben nach § 69b Abs 4 nicht (`no_kraft_beispiele`, `no_kraft_einig_mit_69b`).
* **Vom Mangel zur Folge:** Aus den Angaben zum Akt folgt der Verlust, etwa wenn die Zeugen beim Vorlesen fehlen oder ein Dolmetscher fehlt (`no_akt_beispiele`).
* **Zivilrechtliche Folge** nur dort, wo das Gesetz den Notariatsakt für das Geschäft verlangt (`no_form_beispiele`).

## Annahmen

* `urkundenkraft66` nimmt die Verletzung der §§ 54 bis 65 und das Fehlen eines Inhalts nach Abs 1 als Wertung; `urkundenkraftAkt66` leitet beides aus den Angaben zum Akt ab (ab 1. 8. 2024, weil § 55 in der heutigen Fassung erst dann gerechnet wird). Die Funktionen gelten ab 1. Juli 2022 (älteste gelesene Fassung von § 68); davor `none`. Lit f hat erst seit 1. August 2024 die Vorlage nicht oder schwer vorlesbarer Beilagen.

## Nicht modelliert

* @nicht-modelliert p68/abs1/litb/satz1: Nur der erste Satzteil von lit b (‚… (§.‘); die Regel steht mit Satz 2 in `fehlend68`.
* Heilung des Formmangels durch Erfüllung oder andere Gesetze (etwa Notariatsaktsgesetz), Haftung des Notars.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 66, 68 NO (Inhalt und Unterschriften des Notariatsakts, Verlust der Kraft einer öffentlichen Urkunde), OGH RS0131957, RS0132337, RS0132336, RS0070805 | `no_kraft_beispiele`, `no_inhalt_beispiele`, `no_unterschriften_beispiele`, `no_form_beispiele`

namespace AustrianLawLean.NO.NotariatsaktMaengel

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)
open AustrianLawLean.NO.Wirkungskreis (abFassung)

/-! ## § 68 Abs 1: Inhalt -/

/-- Die Bestandteile des Akts nach § 68 Abs 1. -/
structure Inhalt68 where
  /-- lit a: Ort, Jahr, Monat und Tag. -/
  ortUndDatum : Bool
  /-- lit b: Namen und Amtssitz des Notars und eines zweiten Notars. -/
  notarAngaben : Bool
  /-- lit c: Namen der Parteien, Zeugen, Vertrauenspersonen und Dolmetscher. -/
  personenNamen : Bool
  /-- lit e: Inhalt des Geschäfts mit Hinweis auf Vollmachten und nicht angeheftete Beilagen. -/
  geschaeftsinhalt : Bool
  /-- lit f: Anführung der Vorlesung oder der ersetzenden Förmlichkeiten. -/
  vorlesungOderErsatz : Bool
  /-- lit f: nicht oder schwer vorlesbare Beilagen, deren Vorlesung erforderlich wäre, sind vorgelegt und angeführt (seit 1. August 2024). -/
  beilagenVorgelegtOderNichtNoetig : Bool
  /-- lit f: Anführung der Genehmigung durch die Parteien. -/
  genehmigung : Bool
  /-- lit g: die Unterschriften. -/
  unterschriften : Bool
  /-- lit h: Unterschrift (mit Siegel) beziehungsweise Beurkundungssignatur des Notars. -/
  notarunterschrift : Bool
  deriving DecidableEq, Repr

/-- Die Literae des § 68 Abs 1. -/
inductive Litera68 where
  | a | b | c | e | f | g | h
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1:** Welche Bestandteile fehlen? Die Vorlage nicht vorlesbarer Beilagen gehört erst seit 1. August 2024 zu lit f. `none` vor dem 1. Juli 2022.
    * @key p68/abs1/satz1
    * @key p68/abs1/lita
    * @key p68/abs1/litb/satz2
    * @key p68/abs1/litc
    * @key p68/abs1/lite
    * @key p68/abs1/litf -/
def fehlend68 (stichtag : Datum) (i : Inhalt68) : Option (List Litera68) :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    ((if i.ortUndDatum then [] else [.a]) ++ (if i.notarAngaben then [] else [.b]) ++ (if i.personenNamen then [] else [.c]) ++
     (if i.geschaeftsinhalt then [] else [.e]) ++
     (if i.vorlesungOderErsatz && i.genehmigung && (Datum.lt stichtag ⟨2024, 8, 1⟩ || i.beilagenVorgelegtOderNichtNoetig) then [] else [.f]) ++
     (if i.unterschriften then [] else [.g]) ++ (if i.notarunterschrift then [] else [.h]))

/-! ## § 68 Abs 1 lit g und h: Unterschriften -/

/-- Wie die Unterschrift einer Partei oder eines Zeugen zustande kommt. -/
inductive Zeichnung where
  | unterschrift
  /-- Handzeichen; `nameBeigesetzt`: der Name ist von der vorgesehenen Person beigesetzt. -/
  | handzeichen (nameBeigesetzt : Bool)
  /-- Auch kein Handzeichen möglich: Hindernis angeführt und von den Aktszeugen bestätigt. -/
  | keinHandzeichen (hindernisAngefuehrt vonAktszeugenBestaetigt : Bool)
  | elektronischeSignatur
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 lit g Satz 3 bis 6:** Ist die Zeichnung einer Person in Ordnung? Elektronisch errichtet: elektronische Signatur; nur im Fall des § 69b Abs 4a (`nach69bAbs4a`: eine physisch anwesende Partei unterschreibt auf dem Ausdruck oder Papier händisch)
    zählt auch die händische Zeichnung. Auf Papier: Unterschrift, bei Schreibunfähigkeit Handzeichen mit Namensbeisetzung, ohne Handzeichen Anführung und Bestätigung.
    * @key p68/abs1/litg/satz3
    * @key p68/abs1/litg/satz4
    * @key p68/abs1/litg/satz5
    * @key p68/abs1/litg/satz6 -/
def zeichnungGehoerig68 (stichtag : Datum) (elektronischerAkt nach69bAbs4a : Bool) (z : Zeichnung) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (let haendischZulaessig := !elektronischerAkt || nach69bAbs4a
     match z with
     | .elektronischeSignatur => elektronischerAkt
     | .unterschrift => haendischZulaessig
     | .handzeichen n => haendischZulaessig && n
     | .keinHandzeichen a b => haendischZulaessig && a && b)

/-- Wer außer den Parteien unterschreiben muss. -/
inductive Mitwirkende where
  | zeugen | vertrauensperson | dolmetsch
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 lit g Satz 1:** Haben alle unterschrieben, die nach dem Gesetz unterschreiben müssen: die Parteien und die notwendig zugezogenen Zeugen, Vertrauenspersonen und Dolmetscher?
    * @key p68/abs1/litg/satz1 -/
def unterschriftenVollstaendig68 (stichtag : Datum) (alleParteien : Bool) (notwendig unterschrieben : List Mitwirkende) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag (alleParteien && notwendig.all (fun m => unterschrieben.contains m))

/-- Wo der Identitätszeuge unterschreiben darf. -/
inductive Ort68 where
  | schlussDerUrkunde | nachDerIdentitaetsanfuehrung | sonstWo
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 lit g Satz 2:** Identitätszeugen können am Schluss oder nach der Anführung der Identitätsbestätigung unterschreiben; für andere Stellen sagt der Satz nichts.
    * @key p68/abs1/litg/satz2 -/
def identitaetszeugeOrt68 (stichtag : Datum) (o : Ort68) : Option Ausgang :=
  abFassung ⟨2022, 7, 1⟩ stichtag (match o with | .sonstWo => .nichtGeregelt | _ => .besteht)

/-- Die Art, wie der Notar den Akt fertigt. -/
structure Notarfertigung where
  elektronisch : Bool
  /-- Auf Papier: Unterschrift mit Amtssiegel; elektronisch: Beurkundungssignatur. -/
  gefertigt : Bool
  /-- Auf Papier: Amtssiegel beigedrückt. -/
  siegel : Bool
  /-- Elektronisch: alle anderen Unterschriften waren schon beigesetzt. -/
  zuletzt : Bool
  /-- Zweiter Notar nach § 56 Abs 2 zugezogen. -/
  zweiterNotarZugezogen : Bool
  zweiterNotarGefertigt : Bool
  deriving DecidableEq, Repr

/-- **§ 68 Abs 1 lit h:** Ist die Fertigung durch den Notar in Ordnung?
    * @key p68/abs1/lith -/
def notarfertigung68 (stichtag : Datum) (n : Notarfertigung) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (n.gefertigt && (if n.elektronisch then n.zuletzt else n.siegel) && (!n.zweiterNotarZugezogen || n.zweiterNotarGefertigt))

/-! ## § 68 Abs 2 -/

/-- Die Angaben nach § 68 Abs 2. -/
structure Angaben682 where
  anschriften : Bool
  identitaetsangabe : Bool
  /-- Wird das Geburtsdatum beurkundet, muss angegeben sein, ob es bekannt oder wie es bestätigt ist. -/
  geburtsdatumBeurkundet : Bool
  geburtsdatumAngabe : Bool
  elektronisch : Bool
  elektronischVermerkt : Bool
  deriving DecidableEq, Repr

/-- **§ 68 Abs 2 Satz 1 bis 3:** Sind die zusätzlichen Angaben vollständig?
    * @key p68/abs2/satz1
    * @key p68/abs2/satz2
    * @key p68/abs2/satz3 -/
def angabenVollstaendig682 (stichtag : Datum) (a : Angaben682) : Option Bool :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (a.anschriften && a.identitaetsangabe && (!a.geburtsdatumBeurkundet || a.geburtsdatumAngabe) && (!a.elektronisch || a.elektronischVermerkt))

/-! ## Die Folge: eine Funktion -/

/-- Die festgestellten Mängel. -/
structure Maengel66 where
  /-- Außerachtlassung der in den §§ 54 bis 65 gebotenen Förmlichkeiten und Vorsichten. -/
  verstoss54bis65 : Wertung
  /-- Ein Bestandteil nach § 68 Abs 1 fehlt. -/
  fehlt68Abs1 : Wertung
  /-- Verstoß gegen § 68 Abs 2 (auch die Angaben nach § 69b Abs 4 Satz 2). -/
  verstoss68Abs2 : Bool
  deriving DecidableEq, Repr

/-- Was mit der Kraft einer öffentlichen Urkunde geschieht. -/
inductive Urkundenkraft where
  | verloren
  /-- Die §§ 66 und 68 nehmen sie nicht weg; andere Bestimmungen bleiben unberührt. -/
  | dadurchNichtBeruehrt
  | offen
  deriving DecidableEq, Repr

/-- **§ 66 und § 68 Abs 1 und Abs 2 Schlusssatz:** Verliert der Akt die Kraft einer öffentlichen Urkunde? Ein Verstoß gegen §§ 54 bis 65 oder ein fehlender Bestandteil nach Abs 1 nimmt sie; ein Verstoß gegen Abs 2 allein nicht.
    * @key p66/t1/satz1
    * @key p66/t1/satz2
    * @key p68/abs2/satz4 -/
def urkundenkraft66 (stichtag : Datum) (m : Maengel66) : Option Urkundenkraft :=
  abFassung ⟨2022, 7, 1⟩ stichtag
    (match Wertung.oder m.verstoss54bis65 m.fehlt68Abs1 with
     | .ja => .verloren
     | .offen => .offen
     | .nein => .dadurchNichtBeruehrt)

/-- **VwGH 92/16/0102; OGH 2 Ob 13/18b:** Ist der Vertrag formgültig, wenn er nach §§ 66, 68 die Kraft einer öffentlichen Urkunde verloren hat? Nicht, wenn das Gesetz für das Geschäft einen Notariatsakt verlangt. Sonst sagt das Modell nichts.
    Nur der Verlust wird behandelt; ohne Verlust folgt daraus nichts über andere Formmängel. -/
def formgueltig66 (notariatsaktGesetzlichVerlangt : Bool) : Urkundenkraft → Ausgang
  | .verloren => if notariatsaktGesetzlichVerlangt then .ausgeschlossen else .nichtGeregelt
  | .offen => if notariatsaktGesetzlichVerlangt then .offen else .nichtGeregelt
  | .dadurchNichtBeruehrt => .nichtGeregelt

/-! ## Vom Mangel zum Verlust: der ganze Akt -/

open AustrianLawLean.NO.NotariatsaktAufnahme (Nachweis55 identitaetBestaetigt55 Bekraeftigung54 bekraeftigungGehoerig54)
open AustrianLawLean.NO.NotariatsaktZeugen (Ausschluss58 Erfordernis Lage erfordernisse zeugenRechtzeitig58)
open AustrianLawLean.NO.NotariatsaktSprache

/-- Die Bestandteile nach § 68 Abs 1 lit a bis f; Unterschriften und Fertigung (lit g, h) werden gerechnet. -/
structure Text68 where
  ortUndDatum : Bool
  notarAngaben : Bool
  personenNamen : Bool
  geschaeftsinhalt : Bool
  vorlesungOderErsatz : Bool
  beilagenVorgelegtOderNichtNoetig : Bool
  genehmigung : Bool
  deriving DecidableEq, Repr

/-- Die Angaben zu einem Akt, aus denen die Verstöße gegen die §§ 54 bis 65 und 68 folgen. -/
structure Akt66 where
  elektronisch : Bool
  /-- § 54: die Bekräftigung einer Privaturkunde, wenn der Akt eine ist. -/
  bekraeftigung54 : Option Bekraeftigung54
  /-- § 55: je Partei der Identitätsnachweis. -/
  nachweise55 : List Nachweis55
  /-- § 57: die mitwirkenden Zeugen; der zweite Wert sagt, ob der Fall des § 65 vorliegt (dann muss der Zeuge die Sprache nicht verstehen). -/
  zeugen57 : List (AustrianLawLean.NO.Beurkundung.Zeuge × Bool)
  zeugenNotwendig : Bool
  gegenwaertigBeimVorlesen : Bool
  gegenwaertigBeimUnterschreiben : Bool
  ausschluss58 : Option Ausschluss58
  /-- §§ 59 bis 61: die Lagen der Parteien und was davon erfüllt wurde. -/
  lagen : List Lage
  erfuellt59 : List Erfordernis
  /-- § 62: bei einem Akt in einer fremden Sprache Verlangen, Qualifikation und Anführung. -/
  fremdsprache62 : Option (Bool × Qualifikation × Bool)
  parteiKundig63 : Wertung
  verzicht63 : Verzicht63
  /-- Der beigezogene Dolmetscher: allgemein beeidet und zertifiziert, und seine Zeugeneigenschaften. -/
  dolmetscher63 : Option (Bool × AustrianLawLean.NO.Beurkundung.Zeuge)
  ohneDolmetscherAngefuehrt63 : Bool
  uebersetzungVerlangt64 : Bool
  erledigt64 : List Schritt64
  lage65 : Zeugenlage65
  dolmetscherFuerZeugen65Beigezogen : Bool
  verstaendlich65 : Bool
  verstaendlichAngefuehrt65 : Bool
  text68 : Text68
  /-- Je Unterfertigendem die Zeichnung und, ob er als anwesende Partei nach § 69b Abs 4a händisch unterschreibt. -/
  zeichnungen : List (Zeichnung × Bool)
  alleParteienUnterschrieben : Bool
  notwendigeMitwirkende : List Mitwirkende
  unterschriebeneMitwirkende : List Mitwirkende
  notar : Notarfertigung
  angaben682 : Angaben682
  deriving DecidableEq, Repr

/-- **§ 66:** Wurde gegen die in den §§ 54 bis 65 gebotenen Förmlichkeiten und Vorsichten verstoßen? Jeder Paragraph wird mit seiner eigenen Rechnung geprüft. §§ 52, 53 und alles außerhalb dieser Paragraphen zählen nicht. -/
def verletzt54bis65 (s : Datum) (a : Akt66) : Wertung :=
  let noetig := (dolmetscherNoetig63 s a.parteiKundig63 a.verzicht63).getD .offen
  let v54 := Wertung.ofBool (a.bekraeftigung54.any (fun b => bekraeftigungGehoerig54 s b == some false))
  let v55 := a.nachweise55.foldl (fun w n => Wertung.oder w (Wertung.nicht ((identitaetBestaetigt55 s n).getD .offen))) Wertung.nein
  let v57 := Wertung.ofBool (a.zeugen57.any (fun z => !AustrianLawLean.NO.Beurkundung.geeignet { z.1 with verstehtSprache := z.1.verstehtSprache || z.2 }))
  let v58 := Wertung.ofBool (zeugenRechtzeitig58 s a.zeugenNotwendig a.gegenwaertigBeimVorlesen a.gegenwaertigBeimUnterschreiben (!a.lagen.isEmpty)
    (a.dolmetscher63.isNone && a.parteiKundig63 != .ja) a.ausschluss58 == some .ausgeschlossen)
  let v59 := Wertung.ofBool (((erfordernisse s a.elektronisch a.lagen).getD []).any (fun e => !a.erfuellt59.contains e))
  let v62 := Wertung.ofBool (a.fremdsprache62.any (fun f => fremdspracheZulaessig62 s f.1 f.2.1 f.2.2 == some .ausgeschlossen))
  let v63 := match a.dolmetscher63 with
    | none => Wertung.oder noetig (Wertung.ofBool (a.parteiKundig63 == .nein && (dolmetscherEntbehrlich63 s a.verzicht63 == some true) && !a.ohneDolmetscherAngefuehrt63))
    | some d => Wertung.und noetig (Wertung.ofBool (dolmetscherTauglich63 s d.1 d.2 != some true))
  let v64 := match a.dolmetscher63 with
    | none => Wertung.nein
    | some _ => Wertung.und noetig (Wertung.ofBool (((schritte64 s true a.uebersetzungVerlangt64).getD []).any (fun x => !a.erledigt64.contains x)))
  let v65 := Wertung.ofBool ((dolmetscherFuerZeugen65 s a.lage65 == some .noetig && !a.dolmetscherFuerZeugen65Beigezogen) ||
    (a.lage65.zeugenNotwendig && a.lage65.sprachunkundigerZeugeGewuenscht && verstaendlichmachung65 s a.verstaendlich65 a.verstaendlichAngefuehrt65 != some true))
  [v54, v55, v57, v58, v59, v62, v63, v64, v65].foldl Wertung.oder .nein

/-- **§§ 66, 68:** Verliert dieser Akt die Kraft einer öffentlichen Urkunde? Aus den Angaben werden die Verstöße gegen §§ 54 bis 65 (`verletzt54bis65`), die fehlenden Bestandteile nach § 68 Abs 1 (`fehlend68`) und die Verstöße gegen Abs 2
    (`angabenVollstaendig682`) abgeleitet und in `urkundenkraft66` zusammengeführt. -/
def urkundenkraftAkt66 (s : Datum) (a : Akt66) : Option Urkundenkraft :=
  let g := a.zeichnungen.all (fun z => zeichnungGehoerig68 s a.elektronisch z.2 z.1 == some true) &&
    unterschriftenVollstaendig68 s a.alleParteienUnterschrieben a.notwendigeMitwirkende a.unterschriebeneMitwirkende == some true
  let h := notarfertigung68 s a.notar == some true && a.notar.elektronisch == a.elektronisch
  let t := a.text68
  let inhalt : Inhalt68 := ⟨t.ortUndDatum, t.notarAngaben, t.personenNamen, t.geschaeftsinhalt, t.vorlesungOderErsatz, t.beilagenVorgelegtOderNichtNoetig, t.genehmigung, g, h⟩
  (abFassung ⟨2024, 8, 1⟩ s ⟨verletzt54bis65 s a, Wertung.ofBool (fehlend68 s inhalt != some []), angabenVollstaendig682 s a.angaben682 != some true⟩).bind
    (urkundenkraft66 s)

/-! ## Beispiele -/

def musterZeuge68 : AustrianLawLean.NO.Beurkundung.Zeuge := ⟨40, true, true, true, false, false⟩

def musterAkt66 : Akt66 where
  elektronisch := false
  bekraeftigung54 := none
  nachweise55 := [.lichtbildausweis]
  zeugen57 := []
  zeugenNotwendig := false
  gegenwaertigBeimVorlesen := true
  gegenwaertigBeimUnterschreiben := true
  ausschluss58 := none
  lagen := []
  erfuellt59 := []
  fremdsprache62 := none
  parteiKundig63 := .ja
  verzicht63 := ⟨false, false, keineQualifikation⟩
  dolmetscher63 := none
  ohneDolmetscherAngefuehrt63 := false
  uebersetzungVerlangt64 := false
  erledigt64 := []
  lage65 := ⟨false, false, keineQualifikation, false⟩
  dolmetscherFuerZeugen65Beigezogen := false
  verstaendlich65 := false
  verstaendlichAngefuehrt65 := false
  text68 := ⟨true, true, true, true, true, true, true⟩
  zeichnungen := [(.unterschrift, false)]
  alleParteienUnterschrieben := true
  notwendigeMitwirkende := []
  unterschriebeneMitwirkende := []
  notar := ⟨false, true, true, false, false, false⟩
  angaben682 := ⟨true, true, false, false, false, false⟩

set_option maxRecDepth 10000 in
theorem no_akt_beispiele :
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ musterAkt66 = some .dadurchNichtBeruehrt ∧ urkundenkraftAkt66 ⟨2024, 7, 31⟩ musterAkt66 = none ∧ urkundenkraftAkt66 ⟨2024, 8, 1⟩ musterAkt66 = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with nachweise55 := [.zeugen []] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with zeugenNotwendig := true, gegenwaertigBeimVorlesen := false } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with zeugenNotwendig := true, gegenwaertigBeimVorlesen := false, ausschluss58 := some ⟨true, true, true, true, true⟩ } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with zeugen57 := [({ musterZeuge68 with alter := 17 }, false)] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with zeugen57 := [({ musterZeuge68 with verstehtSprache := false }, false)] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with zeugen57 := [({ musterZeuge68 with verstehtSprache := false }, true)] } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with notwendigeMitwirkende := [.zeugen] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with notwendigeMitwirkende := [.zeugen], unterschriebeneMitwirkende := [.zeugen] } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with lagen := [.gehoerlos true] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with lagen := [.gehoerlos true], erfuellt59 := [.aktszeugenDurchgehendAnwesend, .anwesenheitImAktAnfuehren, .selbstLesenUndBestaetigenVorUnterschrift] } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with fremdsprache62 := some (false, gerichtsdolmetsch, true) } = some .verloren := by decide

set_option maxRecDepth 10000 in
theorem no_akt_dolmetscher :
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .nein } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .offen } = some .offen ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .nein, dolmetscher63 := some (true, musterZeuge68), erledigt64 := [.willenDurchDolmetschErforschen, .aktInLandesspracheAbfassen, .aufsatzUebersetzenLassen] } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .nein, dolmetscher63 := some (true, musterZeuge68), erledigt64 := [.willenDurchDolmetschErforschen] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .nein, dolmetscher63 := some (false, musterZeuge68), erledigt64 := [.willenDurchDolmetschErforschen, .aktInLandesspracheAbfassen, .aufsatzUebersetzenLassen] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .nein, verzicht63 := musterVerzicht63, ohneDolmetscherAngefuehrt63 := true } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with parteiKundig63 := .nein, verzicht63 := musterVerzicht63 } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with lage65 := ⟨true, true, keineQualifikation, false⟩, verstaendlich65 := true, verstaendlichAngefuehrt65 := true } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with lage65 := ⟨true, true, keineQualifikation, false⟩, dolmetscherFuerZeugen65Beigezogen := true, verstaendlich65 := true, verstaendlichAngefuehrt65 := true } = some .dadurchNichtBeruehrt ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with bekraeftigung54 := some ⟨true, false, false, true, true, true⟩ } = some .verloren := by decide

set_option maxRecDepth 10000 in
theorem no_akt_paragraph68 :
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with text68 := { musterAkt66.text68 with ortUndDatum := false } } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with zeichnungen := [(.elektronischeSignatur, false)] } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with alleParteienUnterschrieben := false } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with notar := ⟨false, true, false, false, false, false⟩ } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with notar := ⟨true, true, false, true, false, false⟩ } = some .verloren ∧
    urkundenkraftAkt66 ⟨2026, 12, 24⟩ { musterAkt66 with angaben682 := ⟨false, false, false, false, false, false⟩ } = some .dadurchNichtBeruehrt := by decide

def vollstaendig68 : Inhalt68 := ⟨true, true, true, true, true, true, true, true, true⟩

theorem no_inhalt_beispiele :
    fehlend68 ⟨2026, 12, 24⟩ vollstaendig68 = some [] ∧ fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with ortUndDatum := false } = some [.a] ∧
    fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with notarAngaben := false } = some [.b] ∧ fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with personenNamen := false } = some [.c] ∧
    fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with geschaeftsinhalt := false } = some [.e] ∧ fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with vorlesungOderErsatz := false } = some [.f] ∧
    fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with genehmigung := false } = some [.f] ∧ fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with beilagenVorgelegtOderNichtNoetig := false } = some [.f] ∧
    fehlend68 ⟨2024, 7, 31⟩ { vollstaendig68 with beilagenVorgelegtOderNichtNoetig := false } = some [] ∧ fehlend68 ⟨2024, 8, 1⟩ { vollstaendig68 with beilagenVorgelegtOderNichtNoetig := false } = some [.f] ∧
    fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with unterschriften := false } = some [.g] ∧ fehlend68 ⟨2026, 12, 24⟩ { vollstaendig68 with notarunterschrift := false } = some [.h] ∧
    fehlend68 ⟨2022, 6, 30⟩ vollstaendig68 = none ∧ fehlend68 ⟨2022, 7, 1⟩ vollstaendig68 = some [] := by decide

theorem no_unterschriften_beispiele :
    zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false .unterschrift = some true ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ true false .unterschrift = some false ∧
    zeichnungGehoerig68 ⟨2026, 12, 24⟩ true true .unterschrift = some true ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ true true (.handzeichen true) = some true ∧
    zeichnungGehoerig68 ⟨2026, 12, 24⟩ true true (.keinHandzeichen true true) = some true ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ true false (.handzeichen true) = some false ∧
    zeichnungGehoerig68 ⟨2026, 12, 24⟩ true false .elektronischeSignatur = some true ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false .elektronischeSignatur = some false ∧
    zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false (.handzeichen true) = some true ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false (.handzeichen false) = some false ∧
    zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false (.keinHandzeichen true true) = some true ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false (.keinHandzeichen true false) = some false ∧ zeichnungGehoerig68 ⟨2026, 12, 24⟩ false false (.keinHandzeichen false true) = some false ∧
    zeichnungGehoerig68 ⟨2022, 6, 30⟩ false false .unterschrift = none ∧ zeichnungGehoerig68 ⟨2022, 7, 1⟩ false false .unterschrift = some true ∧
    unterschriftenVollstaendig68 ⟨2026, 12, 24⟩ true [.zeugen] [.zeugen] = some true ∧ unterschriftenVollstaendig68 ⟨2026, 12, 24⟩ true [.zeugen, .dolmetsch] [.zeugen] = some false ∧
    unterschriftenVollstaendig68 ⟨2026, 12, 24⟩ false [] [] = some false ∧ unterschriftenVollstaendig68 ⟨2026, 12, 24⟩ true [.vertrauensperson] [.vertrauensperson] = some true ∧
    unterschriftenVollstaendig68 ⟨2022, 6, 30⟩ true [] [] = none ∧
    identitaetszeugeOrt68 ⟨2026, 12, 24⟩ .schlussDerUrkunde = some .besteht ∧ identitaetszeugeOrt68 ⟨2026, 12, 24⟩ .nachDerIdentitaetsanfuehrung = some .besteht ∧ identitaetszeugeOrt68 ⟨2026, 12, 24⟩ .sonstWo = some .nichtGeregelt ∧ identitaetszeugeOrt68 ⟨2022, 6, 30⟩ .sonstWo = none ∧
    notarfertigung68 ⟨2026, 12, 24⟩ ⟨false, true, true, false, false, false⟩ = some true ∧ notarfertigung68 ⟨2026, 12, 24⟩ ⟨false, true, false, false, false, false⟩ = some false ∧
    notarfertigung68 ⟨2026, 12, 24⟩ ⟨false, false, true, false, false, false⟩ = some false ∧ notarfertigung68 ⟨2026, 12, 24⟩ ⟨true, true, false, true, false, false⟩ = some true ∧
    notarfertigung68 ⟨2026, 12, 24⟩ ⟨true, true, false, false, false, false⟩ = some false ∧ notarfertigung68 ⟨2026, 12, 24⟩ ⟨false, true, true, false, true, false⟩ = some false ∧
    notarfertigung68 ⟨2026, 12, 24⟩ ⟨false, true, true, false, true, true⟩ = some true ∧ notarfertigung68 ⟨2022, 6, 30⟩ ⟨false, true, true, false, false, false⟩ = none ∧
    angabenVollstaendig682 ⟨2026, 12, 24⟩ ⟨true, true, false, false, false, false⟩ = some true ∧ angabenVollstaendig682 ⟨2026, 12, 24⟩ ⟨false, true, false, false, false, false⟩ = some false ∧
    angabenVollstaendig682 ⟨2026, 12, 24⟩ ⟨true, false, false, false, false, false⟩ = some false ∧ angabenVollstaendig682 ⟨2026, 12, 24⟩ ⟨true, true, true, false, false, false⟩ = some false ∧
    angabenVollstaendig682 ⟨2026, 12, 24⟩ ⟨true, true, true, true, false, false⟩ = some true ∧ angabenVollstaendig682 ⟨2026, 12, 24⟩ ⟨true, true, false, false, true, false⟩ = some false ∧
    angabenVollstaendig682 ⟨2022, 6, 30⟩ ⟨true, true, false, false, false, false⟩ = none := by decide

theorem no_kraft_beispiele :
    urkundenkraft66 ⟨2026, 12, 24⟩ ⟨.ja, .nein, false⟩ = some .verloren ∧ urkundenkraft66 ⟨2026, 12, 24⟩ ⟨.nein, .ja, false⟩ = some .verloren ∧
    urkundenkraft66 ⟨2026, 12, 24⟩ ⟨.nein, .nein, true⟩ = some .dadurchNichtBeruehrt ∧ urkundenkraft66 ⟨2026, 12, 24⟩ ⟨.offen, .nein, false⟩ = some .offen ∧
    urkundenkraft66 ⟨2026, 12, 24⟩ ⟨.offen, .ja, false⟩ = some .verloren ∧ urkundenkraft66 ⟨2022, 6, 30⟩ ⟨.ja, .ja, false⟩ = none ∧ urkundenkraft66 ⟨2022, 7, 1⟩ ⟨.ja, .nein, false⟩ = some .verloren := by decide

/-- Der Verstoß gegen Abs 2 (auch die Angaben nach § 69b Abs 4 Satz 2, für die Abs 2 letzter Satz sinngemäß gilt) ändert das Ergebnis nicht. -/
theorem no_kraft_einig_mit_69b (s : Datum) (v f : Wertung) :
    urkundenkraft66 s ⟨v, f, true⟩ = urkundenkraft66 s ⟨v, f, false⟩ := by
  simp [urkundenkraft66]

theorem no_form_beispiele :
    formgueltig66 true .verloren = .ausgeschlossen ∧ formgueltig66 false .verloren = .nichtGeregelt ∧ formgueltig66 true .offen = .offen ∧
    formgueltig66 false .offen = .nichtGeregelt ∧ formgueltig66 true .dadurchNichtBeruehrt = .nichtGeregelt ∧ formgueltig66 false .dadurchNichtBeruehrt = .nichtGeregelt := by decide

/-! Am ersten Tag der jeweiligen Fassung wird schon geantwortet. -/

set_option maxRecDepth 10000 in
theorem no_fassungsbeginn1_NotariatsaktMaengel :
    unterschriftenVollstaendig68 ⟨2022, 7, 1⟩ true [.zeugen] [.zeugen] = some true ∧
    identitaetszeugeOrt68 ⟨2022, 7, 1⟩ .schlussDerUrkunde = some .besteht ∧
    notarfertigung68 ⟨2022, 7, 1⟩ ⟨false, true, true, false, false, false⟩ = some true ∧
    angabenVollstaendig682 ⟨2022, 7, 1⟩ ⟨true, true, false, false, false, false⟩ = some true := by decide

end AustrianLawLean.NO.NotariatsaktMaengel
