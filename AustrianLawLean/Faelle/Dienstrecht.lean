import AustrianLawLean.BDG.Ernennung
import AustrianLawLean.BDG.Ruhestand
import AustrianLawLean.BDG.Dienstpflichten
import AustrianLawLean.BDG.Verwendung
import AustrianLawLean.BDG.Dienstzeit
import AustrianLawLean.BDG.Urlaub
import AustrianLawLean.BDG.Disziplinar

/-!
# Fall: Ein Jahr im Bundesdienst, vom Urlaub im Eintrittsjahr bis zur Verjährung

**Fiktiver Fall.** Alle Personen, Dienststellen und Zahlen sind erfunden; es gibt keinen Bezug zu einem wirklichen Fall.

## Sachverhalt

Lena (geboren 1998) wird am 1. September 2026 als Beamtin in das provisorische Dienstverhältnis zum Bund aufgenommen, in
Vollzeit, Dienstort Graz. Ihr Monatsbezug beträgt 3 200 Euro. Sie fragt sich:

1. Wie viel Erholungsurlaub hat sie 2026?
2. Sie gibt abends gegen Honorar Nachhilfe. Muss sie das melden, braucht sie eine Genehmigung? Was ändert sich, wenn sie nach der Geburt eines Kindes
   Teilzeit nach dem MSchG nimmt? Was gilt, wenn sie im Vorstand eines Vereins mit Gewinnabsicht sitzt, ohne Einkünfte?
3. Am 15. Jänner 2027 wird ihr die Kündigung zugestellt. Wie lange ist die Frist, wann endet das Dienstverhältnis, und was gälte, wenn die
   Dienstbehörde sie wegen der Nachhilfe kündigen wollte?
4. Wird sie versetzt, etwa nach Wien: Geht das auch ohne wichtiges dienstliches Interesse? Und wenn die Versetzung in ein anderes Ressort ginge?
5. An einem Mittwoch im Februar 2027 arbeitet sie drei Stunden länger, ohne dass es ihr jemand angeordnet hat. Wird das als Mehrdienstleistung anerkannt, wenn sie es
   am 10. Tag meldet? Und wenn eine angeordnete Mehrdienstleistung am Quartalsende nicht ausgeglichen ist?
6. Sie wird disziplinär belangt. Welche Strafen gibt es bei 3 200 Euro, und ist eine Verfügung am 16. Juli 2027 noch zulässig, wenn die Dienstbehörde am 15. Jänner 2027
   Kenntnis erlangt und bis dahin nicht Anzeige erstattet hat?
7. Ihr Abteilungsleiter ist am 1. Juni 1962 geboren: Wann ist sein letzter Diensttag, und wann der eines Kollegen, der am 2. Juni 1962 geboren ist?

## Was der Fall zeigt

* **Urlaub im Eintrittsjahr:** Vier begonnene Monate (September bis Dezember) ergeben ein Drittel von 200 Stunden, aufgerundet 67 Stunden (`urlaub_eintrittsjahr`); mit
  einem Eintritt am 1. Juli gäbe es den vollen Urlaub von 200 Stunden (`urlaub_eintritt_juli`).
* **Nebenbeschäftigung:** Die erwerbsmäßige Nachhilfe ist meldepflichtig, nicht genehmigungspflichtig (`nachhilfe_meldepflichtig`); in Teilzeit nach MSchG
  brauchte sie eine Genehmigung (`nachhilfe_teilzeit_genehmigung`); die Tätigkeit im Vorstand eines gewinnorientierten Vereins ist auch ohne Einkünfte „jedenfalls“ zu melden
  (`vorstand_melden`).
* **Kündigung in der Probezeit:** Dienstbeginn 1. September 2026, Probezeit bis 28. Februar 2027; die Kündigung am 15. Jänner 2027 liegt in der Probezeit, die Frist beträgt einen Monat,
  das Dienstverhältnis endet mit Ablauf des 28. Februar 2027 (`kuendigung_probezeit`). Eine Kündigung, die auf der Nebenbeschäftigung beruht, wäre unzulässig, auch in der Probezeit
  (`kuendigung_wegen_nebenbeschaeftigung`).
* **Versetzung:** Im provisorischen Dienstverhältnis genügt kein besonderes dienstliches Interesse; die Versetzung nach Wien mit wesentlichem wirtschaftlichem Nachteil ist aber unzulässig,
  wenn ein anderer geeigneter Beamter ohne diesen Nachteil bereitsteht (`versetzung_wien_nachteil`). Ein Ressortwechsel ohne Zustimmung macht den Bescheid nichtig
  (`versetzung_ressort_ohne_zustimmung`).
* **Mehrdienstleistung:** Eine nicht angeordnete Mehrdienstleistung wird nur anerkannt, wenn alle vier Voraussetzungen des § 49 Abs 1 Satz 2 BDG vorliegen, auch die Meldung binnen einer Woche;
  bei Meldung am zehnten Tag ist das nicht der Fall (`mdl_nicht_anerkannt`). Die nicht ausgeglichene angeordnete Werktagsmehrdienstleistung wird mit Quartalsende zur Überstunde
  (`mdl_wird_ueberstunde`).
* **Strafen und Verjährung (ohne Anzeige binnen der Frist):** Bei 3 200 Euro ist bis 3 200 Euro Geldbuße, darüber bis 16 000 Euro Geldstrafe, mehr gibt es nicht (`strafen_bei_3200`); die Verfügung am 16. Juli 2027 ist nach sechs Monaten ab
  Kenntnis am 15. Jänner 2027 verspätet (`verfuegung_verspaetet`).
* **Letzter Diensttag (Lesart):** Wer am 1. Juni 1962 geboren ist, scheidet mit Ablauf des 31. Mai 2027 aus, wer am 2. Juni 1962 geboren ist, erst mit Ablauf des 30. Juni 2027
  (`ruhestand_erster_und_zweiter`). Das folgt der Konvention, dass das Lebensjahr mit Ablauf des Vortags des Geburtstags vollendet ist.

## Verwendete Normen

RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen: BDG 1979 § 10 (`NOR40250333`), § 13, § 38, § 49, § 56, § 65, § 92 und § 94 BDG; die
NOR-Nummern stehen in den Dateiköpfen von `BDG.Ernennung`, `BDG.Ruhestand`, `BDG.Verwendung`, `BDG.Dienstzeit`, `BDG.Dienstpflichten`, `BDG.Urlaub` und `BDG.Disziplinar`.

## Nicht modelliert

* Ob eine Kündigung oder Versetzung im Einzelfall gerechtfertigt ist, ob die Nachhilfe den Dienst behindert oder Befangenheit vermuten lässt (Wertungen), das Dienstzeitende des
  Abteilungsleiters bei einem Aufschub (`letzterDiensttag` kennt ihn, hier nicht gebraucht).
* Gehaltsfolgen: Bezug im Eintrittsjahr, Abgeltung der Überstunden, Geldbuße als Betrag, Ruhebezug (GehG 1956 und PG 1965, AP 133).
* Die Probezeit des Abteilungsleiters, sein Anspruch auf Pension, Disziplinarverfahren im Einzelnen (Anzeige, Einleitung, Erkenntnis).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fiktiver Fall: Ein Jahr im Bundesdienst, vom Urlaub im Eintrittsjahr bis zur Verjährung | `urlaub_eintrittsjahr`, `urlaub_eintritt_juli`, `nachhilfe_meldepflichtig`, `nachhilfe_teilzeit_genehmigung`, `vorstand_melden`, `kuendigung_probezeit`, `kuendigung_wegen_nebenbeschaeftigung`, `versetzung_wien_nachteil`, `versetzung_ressort_ohne_zustimmung`, `mdl_nicht_anerkannt`, `mdl_wird_ueberstunde`, `strafen_bei_3200`, `verfuegung_verspaetet`, `ruhestand_erster_und_zweiter`

namespace AustrianLawLean.Faelle.Dienstrecht

/-- Lenas Dienstbeginn. -/
def beginn : Grundlagen.Datum := ⟨2026, 9, 1⟩

/-- Teil 1: Vier begonnene Monate ergeben 67 Stunden. -/
theorem urlaub_eintrittsjahr : BDG.Urlaub.eintrittsjahrAusmass 200 beginn ⟨2026, 12, 31⟩ = 67 := by
  decide

/-- Bei Eintritt am 1. Juli gebührt der volle Urlaub. -/
theorem urlaub_eintritt_juli : BDG.Urlaub.eintrittsjahrAusmass 200 ⟨2026, 7, 1⟩ ⟨2026, 12, 31⟩ = 200 := by
  decide

/-- Die Nachhilfe: erwerbsmäßig, sonst unauffällig. -/
def nachhilfe : BDG.Dienstpflichten.Nebenbeschaeftigung :=
  { blossesInnehaben := false, behindertDienst := false, vermutungBefangenheit := false, gefaehrdetInteressen := false,
    erwerbsmaessig := true, organEinerGewinngerichtetenPerson := false, herabgesetztOderKarenz := false,
    widerstreitetGrundDerMassnahme := false, nebentaetigkeit := false }

/-- Teil 2: In Vollzeit ist die Nachhilfe zu melden. -/
theorem nachhilfe_meldepflichtig : BDG.Dienstpflichten.pruefeNebenbeschaeftigung nachhilfe = .meldepflichtig := by
  decide

/-- In Teilzeit nach MSchG braucht sie eine Genehmigung. -/
theorem nachhilfe_teilzeit_genehmigung :
    BDG.Dienstpflichten.pruefeNebenbeschaeftigung { nachhilfe with herabgesetztOderKarenz := true } = .genehmigungErforderlich := by
  decide

/-- Vorstand eines Vereins mit Gewinnabsicht, ohne Einkünfte: jedenfalls melden. -/
theorem vorstand_melden :
    BDG.Dienstpflichten.pruefeNebenbeschaeftigung
      { nachhilfe with erwerbsmaessig := false, organEinerGewinngerichtetenPerson := true } = .meldepflichtig := by
  decide

/-- Teil 3: Kündigung in der Probezeit, zugestellt am 15. Jänner 2027: ein Monat, Ende mit Ablauf des 28. Februar 2027. -/
theorem kuendigung_probezeit :
    BDG.Ernennung.kuendigungsfristMonate beginn ⟨2027, 1, 15⟩ false = 1 ∧
    BDG.Ernennung.kuendigungsende ⟨2027, 1, 15⟩ 1 = ⟨2027, 2, 28⟩ ∧
    BDG.Ernennung.pruefeKuendigung true none none = .zulaessigInProbezeit := by
  decide

/-- Eine Kündigung, die auf der Nebenbeschäftigung beruht, ist unzulässig, auch in der Probezeit. -/
theorem kuendigung_wegen_nebenbeschaeftigung :
    BDG.Ernennung.pruefeKuendigung true none (some .nebenbeschaeftigung) = .unzulaessigAnlass .nebenbeschaeftigung := by
  decide

/-- Eine Versetzung von Lena nach Wien: kein Anlass, aber provisorisch. -/
def versetzung : BDG.Verwendung.Versetzung :=
  { provisorisch := true, anlaesse := [], andererDienstort := true, wesentlicherNachteil := false,
    andererGeeigneterOhneNachteil := false, disziplinarOhneRechtskraft := false, anderesRessort := false,
    zustimmungAnderesRessort := false, dienstbereichNachParagraph41 := false }

/-- Teil 4: Ohne wesentlichen Nachteil ist die Versetzung zulässig; mit wesentlichem Nachteil, wenn ein anderer geeigneter Beamter ohne Nachteil bereitsteht, nicht. -/
theorem versetzung_wien_nachteil :
    BDG.Verwendung.pruefeVersetzung versetzung = .zulaessig ∧
    BDG.Verwendung.pruefeVersetzung
      { versetzung with wesentlicherNachteil := true, andererGeeigneterOhneNachteil := true } = .unzulaessigWirtschaftlicherNachteil := by
  decide

/-- Ein Ressortwechsel ohne Zustimmung macht den Bescheid nichtig. -/
theorem versetzung_ressort_ohne_zustimmung :
    BDG.Verwendung.pruefeVersetzung { versetzung with anderesRessort := true } = .nichtigOhneZustimmungRessort := by
  decide

/-- Teil 5: Nicht angeordnete Mehrdienstleistung am 17. Februar 2027, gemeldet am 27. Februar 2027 (zehnter Tag danach): nicht anerkannt. -/
theorem mdl_nicht_anerkannt :
    BDG.Dienstzeit.anerkennung false
      { befugterNichtErreichbar := true, schadensabwehr := true, nichtVermeidbar := true, erbracht := ⟨2027, 2, 17⟩,
        gemeldet := some ⟨2027, 2, 27⟩, verhinderungTage := 0 } = .nichtAnerkannt := by
  decide

/-- Nicht ausgeglichene angeordnete Werktagsmehrdienstleistung wird mit Quartalsende zur Überstunde. -/
theorem mdl_wird_ueberstunde :
    BDG.Dienstzeit.folge .werktag false false false = .werktagsueberstunde := by
  decide

/-- Teil 6: Bei 3 200 Euro (in Cent): 3 200 Euro ist noch Geldbuße, 3 200,01 Euro Geldstrafe, 16 000 Euro noch Geldstrafe, 16 000,01 Euro nichts mehr. -/
theorem strafen_bei_3200 :
    BDG.Disziplinar.geldstrafenart 320000 320000 = .geldbusse ∧ BDG.Disziplinar.geldstrafenart 320001 320000 = .geldstrafe ∧
    BDG.Disziplinar.geldstrafenart 1600000 320000 = .geldstrafe ∧ BDG.Disziplinar.geldstrafenart 1600001 320000 = .ueberHoechstmass := by
  decide

/-- Die Verfügung am 16. Juli 2027 ist verspätet, die am 15. Juli 2027 noch rechtzeitig (Kenntnis am 15. Jänner 2027, keine Hemmung). -/
theorem verfuegung_verspaetet :
    BDG.Disziplinar.pruefeVerjaehrung
      { kenntnis := ⟨2027, 1, 15⟩, ende := ⟨2027, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2027, 7, 16⟩,
        einleitung := none, zustellungEinleitung := none, hemmungTage := 0, hemmungAbs2aTage := 0, strafrechtlicheVerjaehrungJahre := none } ⟨2027, 7, 16⟩
      = .verjaehrtZ1SechsMonate ∧
    BDG.Disziplinar.pruefeVerjaehrung
      { kenntnis := ⟨2027, 1, 15⟩, ende := ⟨2027, 1, 10⟩, weg := .disziplinarverfuegung, verfuegungOderAnzeige := some ⟨2027, 7, 15⟩,
        einleitung := none, zustellungEinleitung := none, hemmungTage := 0, hemmungAbs2aTage := 0, strafrechtlicheVerjaehrungJahre := none } ⟨2027, 7, 15⟩
      = .verfolgbar := by
  decide

/-- Teil 7: Letzter Diensttag bei Geburt am 1. Juni 1962 (31. Mai 2027) und am 2. Juni 1962 (30. Juni 2027). -/
theorem ruhestand_erster_und_zweiter :
    BDG.Ruhestand.letzterDiensttagOhneAufschub ⟨1962, 6, 1⟩ = ⟨2027, 5, 31⟩ ∧
    BDG.Ruhestand.letzterDiensttagOhneAufschub ⟨1962, 6, 2⟩ = ⟨2027, 6, 30⟩ := by
  decide

end AustrianLawLean.Faelle.Dienstrecht
