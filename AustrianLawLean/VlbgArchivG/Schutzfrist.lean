import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Landesarchive.Schutzfrist

/-!
# Vorarlberger Archivgesetz: Angebotsfristen und Zugang zu Funktionärsarchivgut (§§ 6, 10, 15)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Archivgesetz, Gesetzesnummer `20000872`, Abruf vom 31. Dezember 2026. Modelliert ist die
Fassung nach der Novelle LGBl. Nr. 44/2025 (in Kraft seit 5. September 2025): § 6 (`LVB40045211`), § 10 (`LVB40045215`, Vorfassung
bis 4. September 2025 nicht gelesen) und § 15 (`LVB40045217`). Vor dem 5. September 2025 steht `nichtGeregelt`. Das Gesetz kennt keine Schutzfrist mit
festem Ablauf: der Zugang zu übernommenem Archivgut ist eine Abwägung (§ 10 Abs 1). Nur der Zugang zu Funktionärsarchivgut nach § 6
Abs 2 und § 7 Abs 2 hängt an einem Datum (§ 10 Abs 2).

Zitate (Wortlaut der Fassung nach LGBl. 44/2025):
* § 6 Abs 1: Die Dokumente „müssen … nach spätestens 20 Jahren dem Landesarchiv zur Übernahme anbieten. Sind die Dokumente einem Akt zugeordnet, so ist der jeweilige Teil des Aktes, der die Dokumente eines Kalenderjahres erfasst, spätestens 20 Jahre nach dem Ende dieses Kalenderjahres dem Landesarchiv anzubieten, sofern die in diesem Kalenderjahr erfassten Dokumente nicht mehr ständig benötigt werden.“
* § 6 Abs 2: „… spätestens 20 Jahre nach ihrer erstmaligen Übergabe an eine nachfolgende Person dem Landesarchiv zur Übernahme anzubieten.“
* § 10 Abs 2: „Für Archivgut nach § 6 Abs. 2 und § 7 Abs. 2 gilt Abs. 1 nur, wenn der betroffene Funktionär oder die betroffene Funktionärin bereits seit 20 Jahren ausgeschieden ist. Bis dorthin besteht ein Recht auf Zugang nur, soweit keine Geheimhaltungsgründe im Sinne des Art. 22a Abs. 2 des Bundes-Verfassungsgesetzes entgegenstehen.“
* § 15 Abs 2: Für Archivgut nach § 6 Abs 2 und § 7 Abs 2, das vor dem Inkrafttreten der Novelle übergeben wurde, gelten „die §§ 6 Abs. 7, 7 Abs. 5 und 10 in der Fassung vor LGBl.Nr. 44/2025 weiter“.

Lesarten:
* **Beginn bei Angebotsfristen:** Der Gesetzestext nennt für § 6 Abs 1 keinen Beginn außer dem Tag, an dem die Dokumente nicht mehr
  ständig benötigt werden (Lesart). Die Frist ist eine Obergrenze, kürzere Organisationsregeln sind nicht erfasst.
* **Jahrestag bei § 10 Abs 2:** Am Tag, an dem seit 20 Jahren ausgeschieden ist, steht `offen` (Baustein `Landesarchive.Schutzfrist`).
* **Übergabe vor 5. September 2025:** Für solches Archivgut gilt nach § 15 Abs 2 die alte Fassung des § 10. Diese ist nicht gelesen,
  deshalb `nichtGeregelt` (keine Aussage nach der neuen Fassung). Die Verfassungsfrage ist im Modell nicht entschieden.

* **Rechnerischer Tag:** Die Angebots- und Bereitstellungsfristen geben den rechnerischen Tag. Ob sich ein Ende an einem Samstag,
  Sonntag oder Feiertag verschiebt, ist offen.

## Rechtsprechung

RIS-Suche nach dem Gesetz (Vwgh, Lvwg, Vfgh; 31. Dezember 2026): zu § 15 Abs 2 die unter „Spannungen“ genannte Entscheidung des LVwG; Rechtssätze sind nicht eingebunden.

LVwG Vorarlberg, LVwG-488-4/2026-R16, ECLI:AT:LVWGVO:2026:LVwG.488.4.2026.R16, 4. Mai 2026: Elektronische Akten eines ausgeschiedenen
Mitglieds der Landesregierung, die das Landesarchiv aus technischen Gründen nicht übernommen hat, die nicht elektronisch gesichert waren
und beim Nachfolger blieben, unterliegen nicht der Übergangsregel des § 15 Abs 2; der Zugang ist nach dem Informationsfreiheitsgesetz zu
beurteilen. Eine „Übernahmefiktion“ kennt das Archivgesetz nicht. Der Bescheid wurde aufgehoben und zurückverwiesen. `zugriffFunktionaer` mit
`uebergabeVor` setzt deshalb eine tatsächliche Übergabe voraus.

## Geltungsbeginn

Fassung nach LGBl. Nr. 44/2025, in Kraft seit 5. September 2025. Vor diesem Tag gibt `zugriffFunktionaer` `nichtGeregelt`, und
`anbietenSpaetestens` `none`, wenn das Angebot vor diesem Tag fällig geworden wäre.

## Spannungen

Keine belegt. Vor dem Landesverwaltungsgericht Vorarlberg (LVwG-383-1/2025-R12, 16. Juni 2026) wurde gerügt, § 15 Abs 2 sei verfassungswidrig. Das Gericht hat die Beschwerde abgewiesen und die Regel für gerechtfertigt gehalten (Abschnitt 6.3). Das Modell folgt daher dem Wortlaut; die Verfassungsfrage ist im Modell nicht entschieden.

## Befunde

* § 10 Abs 2 gibt für Funktionärsarchivgut an jedem Tag genau eine Lage: Zugang nach Abs 1 erst, wenn 20 Jahre ausgeschieden
  (`zugriffFunktionaer`), davor nur ohne Geheimhaltungsgründe; am Jahrestag `offen`.
* Die Angebotspflicht nach § 6 Abs 1 ist nach oben begrenzt: 20 Jahre nach dem Ende des Kalenderjahres für Aktenteile
  (`aktTeilSpaetestens`).

## Nicht modelliert

* § 6 Abs 2 Satz 1 (Unterlagen, die nicht beim Nachfolger bleiben, sind unverzüglich nach dem Ausscheiden anzubieten): keine Frist in
  Zahlen. `anbietenSpaetestens` rechnet diese Pflicht nicht.
* § 6 Abs 3 bis 8 (Personenbezogene Daten, Übernahme, Protokoll): keine Frist.
* § 7 Abs 1 und 2 (Gemeindearchiv) sind gleichgebaut; nicht gesondert modelliert.
* § 9 (Erhaltung, digitales Archivgut): keine Frist.
* § 10 Abs 1 (Zugang und Abwägung mit überwiegenden Interessen), Abs 3 bis 6 (Ausnahmebewilligung, Verfahren, Benutzungsordnung): Wertungen.
* § 11 (Betroffenenrechte): Wertung.
* § 15 Abs 1 (anhängige Zugangsersuchen): Verfahren, nicht hier.
* § 15 Abs 3 (private Übergabe vor der Novelle, alte Gründe der Zugangsverweigerung nach § 11 Abs 2): nicht modelliert; offen.

## Stellen

@key 20000872/p6@LVB40045211/abs1/satz1
@key 20000872/p6@LVB40045211/abs1/satz2
@nicht-modelliert 20000872/p6@LVB40045211/abs1/satz3: Gesetzlich anderes: die Funktionen prüfen das nicht und rechnen die Frist des Gesetzes.
@nicht-modelliert 20000872/p6@LVB40045211/abs1/satz4: Verweis auf Abs 2: keine Frist.
@nicht-modelliert 20000872/p6@LVB40045211/abs2/satz1: Unverzügliches Anbieten nach dem Ausscheiden: keine Zahl; keine Funktion rechnet diese Pflicht.
@key 20000872/p6@LVB40045211/abs2/satz2
@nicht-modelliert 20000872/p6@LVB40045211/abs3-8: Personenbezogene Daten, Form, Übernahme, Protokoll: keine Frist.
@nicht-modelliert 20000872/p10@LVB40045215/abs1: Zugang mit Abwägung: Wertung.
@key 20000872/p10@LVB40045215/abs2/satz1
@key 20000872/p10@LVB40045215/abs2/satz2
@nicht-modelliert 20000872/p10@LVB40045215/abs3-6: Ausnahmebewilligung, Verfahren, Benützungsordnung: keine Frist.
@nicht-modelliert 20000872/p15@LVB40045217/abs1: Anhängige Ersuchen: Verfahren, ohne Frist.
@key 20000872/p15@LVB40045217/abs2/satz1-2
@nicht-modelliert 20000872/p15@LVB40045217/abs2/satz3-4: Zugang während der Schutzfrist nach der alten Fassung: nicht gelesen; `zugriffFunktionaer` gibt dafür `nichtGeregelt`.
@nicht-modelliert 20000872/p15@LVB40045217/abs3: Private Übergabe vor der Novelle: keine Funktion rechnet sie; die Frage bleibt offen.

-/

-- Modultabelle: § 6 Abs 1 und 2 Vorarlberger Archivgesetz (Angebot 20 Jahre, Kalenderjahr), § 10 Abs 2 (Zugang zu Funktionärsarchivgut, 20 Jahre nach Ausscheiden), § 15 Abs 2 (Übergangsregel) | `vlbg_zugriff_vor_fassung`, `vlbg_zugriff_uebergabe_vor`

namespace AustrianLawLean.VlbgArchivG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Landesarchive

/-- Angebotsfrist nach § 6 Abs 1 und 2 in Jahren. -/
def anbietenJahre : Nat := 20

/-- Beginn der modellierten Fassung: 5. September 2025 (LGBl. Nr. 44/2025). -/
def gilt_ab : Datum := ⟨2025, 9, 5⟩

/-- Zugang zu Archivgut nach § 10 (Funktionärsarchivgut, § 6 Abs 2 und § 7 Abs 2). -/
inductive Zugriff where
  /-- Zugang nach § 10 Abs 1 (Abwägung mit überwiegenden Interessen, Gefährdung). -/
  | abs1Gilt
  /-- Zugang nur, soweit keine Geheimhaltungsgründe nach Art 22a Abs 2 B-VG entgegenstehen (§ 10 Abs 2 Satz 2). -/
  | nurOhneGeheimhaltung
  /-- Am Tag, an dem die 20 Jahre voll sind (Lesart). -/
  | offen
  /-- Vor `gilt_ab` oder bei Übergabe vor der Novelle (§ 15 Abs 2): die alte Fassung ist nicht gelesen. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Spätester Tag der Angebotspflicht nach § 6 Abs 1 bei einem Akt-Teil eines Kalenderjahres: 20 Jahre nach dem Ende dieses
    Kalenderjahres (31. Dezember). Die Pflicht entsteht nur, wenn die Dokumente dieses Jahres nicht mehr ständig benötigt werden (Eingabe `nichtMehrBenoetigt`); sonst `none`. `none` auch, wenn der Tag vor `gilt_ab` liegt. -/
def aktTeilSpaetestens (jahr : Nat) (nichtMehrBenoetigt : Bool) : Option Datum :=
  let d : Datum := ⟨jahr + anbietenJahre, 12, 31⟩
  if !nichtMehrBenoetigt then none
  else if Datum.lt d gilt_ab then none else some d

/-- Spätester Tag der Angebotspflicht nach § 6 Abs 1 bei sonstigen Dokumenten: 20 Jahre nach dem Tag, an dem sie nicht mehr
    ständig benötigt werden (Lesart). `none`, wenn die Frist vor `gilt_ab` endet. -/
def anbietenSpaetestens (nichtMehrBenoetigt : Datum) : Option Datum :=
  let d := jahrestag nichtMehrBenoetigt anbietenJahre
  if Datum.lt d gilt_ab then none else some d

/-- Spätester Tag der Angebotspflicht nach § 6 Abs 2 bei Funktionsunterlagen: 20 Jahre nach der erstmaligen Übergabe an die
    nachfolgende Person. `none`, wenn die Frist vor `gilt_ab` endet. -/
def nachfolgeSpaetestens (erstmalsUebergeben : Datum) : Option Datum :=
  let d := jahrestag erstmalsUebergeben anbietenJahre
  if Datum.lt d gilt_ab then none else some d

/-- Zugang zu Funktionärsarchivgut am Stichtag (§ 10 Abs 2). `uebergabeVor` ist die Eingabe aus § 15 Abs 2: übergeben vor dem
    5. September 2025. Sonst zählen die 20 Jahre ab dem Ausscheiden aus dem Amt. -/
def zugriffFunktionaer (ausgeschieden stichtag : Datum) (uebergabeVor : Bool) : Zugriff :=
  if Datum.lt stichtag gilt_ab || uebergabeVor then .nichtGeregelt
  else match an (jahrestag ausgeschieden anbietenJahre) stichtag with
    | .laeuft _ => .nurOhneGeheimhaltung
    | .abgelaufen => .abs1Gilt
    | _ => .offen

theorem vlbg_zugriff_vor_fassung (a s : Datum) (u : Bool) (h : Datum.lt s gilt_ab = true) :
    zugriffFunktionaer a s u = .nichtGeregelt := by
  simp [zugriffFunktionaer, h]

theorem vlbg_zugriff_uebergabe_vor (a s : Datum) (h : Datum.lt s gilt_ab = false) :
    zugriffFunktionaer a s true = .nichtGeregelt := by
  simp [zugriffFunktionaer, h]

example : zugriffFunktionaer ⟨2010, 6, 1⟩ ⟨2026, 1, 1⟩ false = .nurOhneGeheimhaltung := by decide
example : zugriffFunktionaer ⟨2005, 6, 1⟩ ⟨2026, 1, 1⟩ false = .abs1Gilt := by decide
example : zugriffFunktionaer ⟨2006, 1, 1⟩ ⟨2026, 1, 1⟩ false = .offen := by decide
example : zugriffFunktionaer ⟨2005, 6, 1⟩ ⟨2026, 1, 1⟩ true = .nichtGeregelt := by decide
example : zugriffFunktionaer ⟨2005, 6, 1⟩ ⟨2026, 1, 1⟩ true ≠ zugriffFunktionaer ⟨2005, 6, 1⟩ ⟨2026, 1, 1⟩ false := by decide
example : zugriffFunktionaer ⟨2005, 6, 1⟩ ⟨2025, 9, 4⟩ false = .nichtGeregelt := by decide
example : aktTeilSpaetestens 2010 true = some ⟨2030, 12, 31⟩ := by decide
example : aktTeilSpaetestens 2010 false = none := by decide
example : aktTeilSpaetestens 1990 true = none := by decide
example : anbietenSpaetestens ⟨2026, 1, 1⟩ = some ⟨2046, 1, 1⟩ := by decide
example : anbietenSpaetestens ⟨2005, 9, 4⟩ = none := by decide
example : nachfolgeSpaetestens ⟨2026, 3, 1⟩ = some ⟨2046, 3, 1⟩ := by decide
example : nachfolgeSpaetestens ⟨2004, 3, 1⟩ = none := by decide

end AustrianLawLean.VlbgArchivG
