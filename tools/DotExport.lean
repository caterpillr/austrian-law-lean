import AustrianLawLean.Grundlagen.Pflichtschablone
import AustrianLawLean.Gerichte.Diagramm
import AustrianLawLean.ABGB.Verzug
import AustrianLawLean.KSchG.RuecktrittAblauf
import AustrianLawLean.EMRK.EingriffAblauf
import AustrianLawLean.Grundlagen.StufenbauDiagramm
import AustrianLawLean.ZPO.DiagrammAblauf
import AustrianLawLean.ZPO.DiagrammVerfahrensgang
import AustrianLawLean.ZPO.DiagrammVerweise
import AustrianLawLean.ZPO.DiagrammWiedereinsetzung
import AustrianLawLean.SPG.DiagrammAusweis
import AustrianLawLean.VGG.DiagrammMangel
import AustrianLawLean.ASVG.DiagrammArbeitsunfall
import AustrianLawLean.ASVG.DiagrammKrankengeld
import AustrianLawLean.ASVG.DiagrammHinterbliebene
import AustrianLawLean.ASVG.DiagrammAnmeldung
import AustrianLawLean.ASVG.DiagrammInvaliditaet
import AustrianLawLean.ASVG.DiagrammWitwenpension
import AustrianLawLean.FAGG.DiagrammRuecktritt
import AustrianLawLean.KSchG.DiagrammLieferung
import AustrianLawLean.ABGB.DiagrammErbfolge
import AustrianLawLean.MRG.DiagrammKuendigung
import AustrianLawLean.MRG.DiagrammBefristung
import AustrianLawLean.MRG.DiagrammMiethoehe
import AustrianLawLean.MRG.DiagrammAbloese
import AustrianLawLean.VStG.DiagrammStrafzettel
import AustrianLawLean.AVG.DiagrammBescheid
import AustrianLawLean.ZustG.DiagrammHinterlegung
import AustrianLawLean.VwGVG.DiagrammSaeumnis
import AustrianLawLean.BAO.DiagrammFinanzamt
import AustrianLawLean.VwGG.DiagrammHoechstgericht
import AustrianLawLean.BMSVG.DiagrammAbfertigung
import AustrianLawLean.MSchG.DiagrammSchwangerArbeit
import AustrianLawLean.MSchG.DiagrammElternteilzeit
import AustrianLawLean.ARG.DiagrammSonntagsarbeit
import AustrianLawLean.AZG.DiagrammUeberstunden
import AustrianLawLean.ASGG.DiagrammKlage67
import AustrianLawLean.AZG.DiagrammAmSteuer
import AustrianLawLean.FSG.DiagrammProbezeit
import AustrianLawLean.FSG.DiagrammAuslandsfuehrerschein
import AustrianLawLean.FSG.DiagrammAbnahme39
import AustrianLawLean.FSG.DiagrammFuehrerscheinZurueck
import AustrianLawLean.FSGGV.DiagrammAnfall
import AustrianLawLean.FSG.DiagrammBefristung
import AustrianLawLean.FSG.DiagrammVormerkdelikt
import AustrianLawLean.AZG.DiagrammDienstplan
import AustrianLawLean.SPG.DiagrammBeschwerde
import AustrianLawLean.WaffGG.DiagrammSchuss
import AustrianLawLean.WaffG.DiagrammWaffe
import AustrianLawLean.NRWO.DiagrammWahlrecht
import AustrianLawLean.FLAG.DiagrammFamilienbeihilfe
import AustrianLawLean.UrlG.DiagrammKrankImUrlaub
import AustrianLawLean.SPG.DiagrammFingerabdruecke
import AustrianLawLean.StPO.DiagrammAblauf
import AustrianLawLean.StPO.DiagrammHaft
import AustrianLawLean.StPO.DiagrammRechtsmittel
import AustrianLawLean.StPO.DiagrammVerweise
import AustrianLawLean.StPO.DiagrammZustaendigkeit
import AustrianLawLean.WrBO.DiagrammKurzzeitvermietung
import AustrianLawLean.AngG.DiagrammFristlos26
import AustrianLawLean.WRG.DiagrammBauenAmWasser38
import AustrianLawLean.WRG.DiagrammZustaendigkeit98
import AustrianLawLean.WRG.DiagrammBewilligung
import AustrianLawLean.WRG.DiagrammOelunfall31
import AustrianLawLean.WRG.DiagrammOhneBewilligung138
import AustrianLawLean.Aufbewahrung.DiagrammDarfDasWeg
import AustrianLawLean.Draussen.DiagrammBaum
import AustrianLawLean.Formvorschriften.DiagrammTestament
import AustrianLawLean.MedienG.DiagrammPflichtexemplare
import AustrianLawLean.Bestattung.Diagramm
import AustrianLawLean.Hundehaltung.DiagrammAnschaffung
import AustrianLawLean.Wahlen.DiagrammGemeinde
import AustrianLawLean.JagdFischerei.DiagrammFischen

/-!
# Schreibt die DOT-Dateien der Beispiele (AP 200)

Aufruf (aus dem Wurzelverzeichnis des Projekts, nach `lake build` der Module):

    tools/begrenzt.sh lake env lean --run tools/DotExport.lean [Verzeichnis]

oder, mit anschließendem Rendern der SVG-Dateien durch Graphviz, `tools/dot_export.sh`. Das Verzeichnis ist voreingestellt `site/dot`.
Die Diagramme selbst kommen aus Lean (`Diagramm.toDot`); dieses Skript schreibt sie nur in Dateien.
-/

open AustrianLawLean
open AustrianLawLean.Grundlagen.Diagramm

/-- Die Beispieldiagramme: Dateiname (ohne Endung) und Diagramm. -/
def beispiele : List (String × Diagramm) :=
  [ ("pflicht-beispiel",
      Grundlagen.Pflichtschablone.beispiel.diagramm [⟨⟨2027, 3, 10⟩, .handlung "Zahlung"⟩] ⟨2027, 4, 1⟩),
    ("abgb-verzug", ABGB.Verzug.ablaufBeispiel),
    ("kschg-ruecktritt", KSchG.RuecktrittAblauf.diagrammBeispiel),
    ("emrk-eingriff", EMRK.EingriffAblauf.pfadBeispiel),
    ("darf-das-weg", Aufbewahrung.DiagrammDarfDasWeg.diagramm),
    ("baum-faellen", Draussen.DiagrammBaum.diagramm),
    ("erbe-start", ABGB.DiagrammErbfolge.startDiagramm),
    ("erbe-partner", ABGB.DiagrammErbfolge.partnerDiagramm),
    ("erbe-ohne-partner", ABGB.DiagrammErbfolge.ohneDiagramm),
    ("erbe-ferner", ABGB.DiagrammErbfolge.fernDiagramm),
    ("erbe-wohnung", ABGB.DiagrammErbfolge.wohnDiagramm),
    ("testament-form", Formvorschriften.DiagrammTestament.diagramm),
    ("fischen-darf-ich", JagdFischerei.DiagrammFischen.diagramm),
    ("stufenbau", Grundlagen.StufenbauDiagramm.stufenbau),
    ("stufenbau-konflikt", Grundlagen.StufenbauDiagramm.konfliktBeispiel),
    ("stufenbau-fehlerkalkuel", Grundlagen.StufenbauDiagramm.fehlerkalkuelBeispiel),
    ("zpo-ablauf", ZPO.DiagrammAblauf.ablaufDiagramm),
    ("zpo-mahnverfahren", ZPO.DiagrammVerfahrensgang.mahnDiagramm),
    ("zpo-berufung", ZPO.DiagrammVerfahrensgang.berufungDiagramm),
    ("zpo-revision", ZPO.DiagrammVerfahrensgang.revisionDiagramm),
    ("zpo-wiedereinsetzung", ZPO.DiagrammWiedereinsetzung.wiedereinsetzungDiagramm),
    ("zpo-verweise", ZPO.DiagrammVerweise.verweisDiagramm),
    ("stpo-ablauf", StPO.DiagrammAblauf.ablaufDiagramm),
    ("stpo-zustaendigkeit", StPO.DiagrammZustaendigkeit.zustaendigkeitDiagramm),
    ("stpo-uhaft", StPO.DiagrammHaft.uhaftDiagramm),
    ("stpo-haftfristen", StPO.DiagrammHaft.haftfristenDiagramm),
    ("stpo-rechtsmittel", StPO.DiagrammRechtsmittel.rechtsmittelDiagramm),
    ("stpo-verweise", StPO.DiagrammVerweise.verweisDiagramm),
    ("kurzzeitvermietung", WrBO.DiagrammKurzzeitvermietung.diagramm),
    ("wasserbewilligung", WRG.DiagrammBewilligung.diagramm),
    ("bauen-am-wasser", WRG.DiagrammBauenAmWasser38.diagramm),
    ("wasserrechtsbehoerde", WRG.DiagrammZustaendigkeit98.diagramm),
    ("oelunfall", WRG.DiagrammOelunfall31.diagramm),
    ("fristlos", AngG.DiagrammFristlos26.diagramm),
    ("ohne-bewilligung-am-wasser", WRG.DiagrammOhneBewilligung138.diagramm),
    ("pflichtexemplare", MedienG.DiagrammPflichtexemplare.diagramm),
    ("pflichtexemplare-stellen", MedienG.DiagrammPflichtexemplare.stellenDiagramm),
    ("hund-bundeskurs", Hundehaltung.DiagrammAnschaffung.kursDiagramm),
    ("hund-land", Hundehaltung.DiagrammAnschaffung.landDiagramm),
    ("urne-zuhause", Bestattung.Diagramm.diagramm),
    ("wahlen-gemeinde", Wahlen.DiagrammGemeinde.diagramm),
    ("polizeikontrolle", SPG.DiagrammAusweis.diagramm),
    ("sv-unfall-art", ASVG.DiagrammArbeitsunfall.artDiagramm),
    ("sv-unfall-unterwegs", ASVG.DiagrammArbeitsunfall.unterwegsDiagramm),
    ("sv-unfall-rente", ASVG.DiagrammArbeitsunfall.renteDiagramm),
    ("sv-krankengeld-anspruch", ASVG.DiagrammKrankengeld.anspruchDiagramm),
    ("sv-krankengeld-dauer", ASVG.DiagrammKrankengeld.dauerDiagramm),
    ("sv-krankengeld-wieder", ASVG.DiagrammKrankengeld.wiederDiagramm),
    ("sv-tod-wer", ASVG.DiagrammHinterbliebene.werDiagramm),
    ("sv-tod-partner", ASVG.DiagrammHinterbliebene.partnerDiagramm),
    ("sv-tod-familie", ASVG.DiagrammHinterbliebene.familieDiagramm),
    ("sv-tod-antrag", ASVG.DiagrammHinterbliebene.antragDiagramm),
    ("sv-anmeldung-art", ASVG.DiagrammAnmeldung.artDiagramm),
    ("sv-anmeldung-tun", ASVG.DiagrammAnmeldung.tunDiagramm),
    ("sv-invalid-pension", ASVG.DiagrammInvaliditaet.ivDiagramm),
    ("sv-invalid-dauer", ASVG.DiagrammInvaliditaet.dauerDiagramm),
    ("sv-invalid-schutz", ASVG.DiagrammInvaliditaet.schutzDiagramm),
    ("sv-witwen-stand", ASVG.DiagrammWitwenpension.standDiagramm),
    ("sv-witwen-ehe", ASVG.DiagrammWitwenpension.eheDiagramm),
    ("sv-witwen-geschieden", ASVG.DiagrammWitwenpension.geschiedenDiagramm),
    ("kaufen-art", VGG.DiagrammMangel.artDiagramm),
    ("kaufen-maengel", VGG.DiagrammMangel.fristDiagramm),
    ("kaufen-behelfe", VGG.DiagrammMangel.behelfDiagramm),
    ("kaufen-privat", VGG.DiagrammMangel.privatDiagramm),
    ("lieferung", KSchG.DiagrammLieferung.diagramm),
    ("lieferung-gefahr", KSchG.DiagrammLieferung.gefahrDiagramm),
    ("kuendigung-start", MRG.DiagrammKuendigung.startDiagramm),
    ("kuendigung-grund", MRG.DiagrammKuendigung.grundDiagramm),
    ("kuendigung-eigenbedarf", MRG.DiagrammKuendigung.bedarfDiagramm),
    ("kuendigung-zahlen", MRG.DiagrammKuendigung.zahlDiagramm),
    ("kuendigung-zeit", MRG.DiagrammKuendigung.zeitDiagramm),
    ("befristung-endet", MRG.DiagrammBefristung.endetDiagramm),
    ("befristung-dauer", MRG.DiagrammBefristung.dauerDiagramm),
    ("befristung-abgelaufen", MRG.DiagrammBefristung.abgelaufenDiagramm),
    ("befristung-weitergelaufen", MRG.DiagrammBefristung.weitergelaufenDiagramm),
    ("befristung-frueher", MRG.DiagrammBefristung.frueherDiagramm),
    ("befristung-jahr", MRG.DiagrammBefristung.jahrDiagramm),
    ("miethoehe-geltung", MRG.DiagrammMiethoehe.geltungDiagramm),
    ("miethoehe-hoehe", MRG.DiagrammMiethoehe.hoeheDiagramm),
    ("miethoehe-ohne-wasser", MRG.DiagrammMiethoehe.kategorieDDiagramm),
    ("miethoehe-frist", MRG.DiagrammMiethoehe.fristDiagramm),
    ("abloese-erlaubt", MRG.DiagrammAbloese.erlaubtDiagramm),
    ("abloese-moebel", MRG.DiagrammAbloese.moebelDiagramm),
    ("abloese-weitere", MRG.DiagrammAbloese.weitereDiagramm),
    ("abloese-zurueck", MRG.DiagrammAbloese.rueckDiagramm),
    ("ruecktritt", FAGG.DiagrammRuecktritt.diagramm),
    ("ruecktritt-ausnahme", FAGG.DiagrammRuecktritt.ausnahmeDiagramm),
    ("ruecktritt-frist", FAGG.DiagrammRuecktritt.fristDiagramm),
    ("ruecktritt-kosten", FAGG.DiagrammRuecktritt.kostenDiagramm),
    ("strafzettel", VStG.DiagrammStrafzettel.zettelDiagramm),
    ("strafverfuegung", VStG.DiagrammStrafzettel.verfuegungDiagramm),
    ("hinterlegung", ZustG.DiagrammHinterlegung.hinterlegungDiagramm),
    ("zustellung-andere", ZustG.DiagrammHinterlegung.andereDiagramm),
    ("saeumnis", VwGVG.DiagrammSaeumnis.behoerdeDiagramm),
    ("saeumnis-finanzamt", VwGVG.DiagrammSaeumnis.abgabenDiagramm),
    ("fristsetzung", VwGVG.DiagrammSaeumnis.gerichtDiagramm),
    ("finanzamt", BAO.DiagrammFinanzamt.bescheidDiagramm),
    ("finanzamt-zahlen", BAO.DiagrammFinanzamt.zahlenDiagramm),
    ("hoechstgericht", VwGG.DiagrammHoechstgericht.diagramm),
    ("bescheid", AVG.DiagrammBescheid.bescheidDiagramm),
    ("bescheid-klage", AVG.DiagrammBescheid.klageDiagramm),
    ("bescheid-vorentscheidung", AVG.DiagrammBescheid.vorentscheidungDiagramm),
    ("abfertigung", BMSVG.DiagrammAbfertigung.diagramm),
    ("schwanger-arbeit", MSchG.DiagrammSchwangerArbeit.diagramm),
    ("elternteilzeit", MSchG.DiagrammElternteilzeit.diagramm),
    ("sonntagsarbeit", ARG.DiagrammSonntagsarbeit.diagramm),
    ("ueberstunden", AZG.DiagrammUeberstunden.diagramm),
    ("sozialklage", ASGG.DiagrammKlage67.diagramm),
    ("amsteuer", AZG.DiagrammAmSteuer.diagramm),
    ("probefuehrerschein", FSG.DiagrammProbezeit.diagramm),
    ("fsg-befristung", FSG.DiagrammBefristung.diagramm),
    ("fsg-ausland", FSG.DiagrammAuslandsfuehrerschein.diagramm),
    ("fsg-abnahme", FSG.DiagrammAbnahme39.diagramm),
    ("fsg-zurueck", FSG.DiagrammFuehrerscheinZurueck.diagramm),
    ("fsg-vormerkdelikt", FSG.DiagrammVormerkdelikt.diagramm),
    ("anfall", FSGGV.DiagrammAnfall.diagramm),
    ("dienstplan", AZG.DiagrammDienstplan.diagramm),
    ("krank-im-urlaub", UrlG.DiagrammKrankImUrlaub.diagramm),
    ("fingerabdruecke-pflicht", SPG.DiagrammFingerabdruecke.pflichtDiagramm),
    ("fingerabdruecke-loeschung", SPG.DiagrammFingerabdruecke.loeschDiagramm),
    ("polizei-beschwerde", SPG.DiagrammBeschwerde.diagramm),
    ("polizei-schuss", WaffGG.DiagrammSchuss.diagramm),
    ("waffe", WaffG.DiagrammWaffe.diagramm),
    ("wahlrecht", NRWO.DiagrammWahlrecht.waehlenDiagramm),
    ("waehlbarkeit", NRWO.DiagrammWahlrecht.kandidierenDiagramm),
    ("familienbeihilfe", FLAG.DiagrammFamilienbeihilfe.diagramm),
    ("gericht-welches", Gerichte.Diagramm.gerichtDiagramm) ]

def main (args : List String) : IO Unit := do
  let verz := args.headD "site/dot"
  IO.FS.createDirAll verz
  for (name, d) in beispiele do
    IO.FS.writeFile s!"{verz}/{name}.dot" d.toDot
    IO.println s!"{verz}/{name}.dot"
