-- Conjugation tables for 20 high-frequency French verbs.
-- Pronouns: je · tu · il · nous · vous · ils

local M = {}

M.pronouns = { "je", "tu", "il", "nous", "vous", "ils" }

M.tenses = {
  { id = "present",       label = "présent",      example = "I speak / I am speaking" },
  { id = "imparfait",     label = "imparfait",    example = "I was speaking / I used to speak" },
  { id = "futur",         label = "futur simple", example = "I will speak" },
  { id = "conditionnel",  label = "conditionnel", example = "I would speak" },
  { id = "subjonctif",    label = "subjonctif",   example = "it's important that I speak" },
  { id = "passe_compose", label = "passé composé",example = "I spoke / I have spoken" },
}

M.list = {
  {
    infinitive = "parler",
    english    = "to speak",
    conjugations = {
      present       = { je="parle",     tu="parles",     il="parle",     nous="parlons",     vous="parlez",     ils="parlent"     },
      imparfait     = { je="parlais",   tu="parlais",    il="parlait",   nous="parlions",    vous="parliez",    ils="parlaient"   },
      futur         = { je="parlerai",  tu="parleras",   il="parlera",   nous="parlerons",   vous="parlerez",   ils="parleront"   },
      conditionnel  = { je="parlerais", tu="parlerais",  il="parlerait", nous="parlerions",  vous="parleriez",  ils="parleraient" },
      subjonctif    = { je="parle",     tu="parles",     il="parle",     nous="parlions",    vous="parliez",    ils="parlent"     },
      passe_compose = { je="ai parlé",  tu="as parlé",   il="a parlé",   nous="avons parlé", vous="avez parlé", ils="ont parlé"   },
    },
  },
  {
    infinitive = "aimer",
    english    = "to love / to like",
    conjugations = {
      present       = { je="aime",      tu="aimes",      il="aime",      nous="aimons",      vous="aimez",      ils="aiment"      },
      imparfait     = { je="aimais",    tu="aimais",     il="aimait",    nous="aimions",     vous="aimiez",     ils="aimaient"    },
      futur         = { je="aimerai",   tu="aimeras",    il="aimera",    nous="aimerons",    vous="aimerez",    ils="aimeront"    },
      conditionnel  = { je="aimerais",  tu="aimerais",   il="aimerait",  nous="aimerions",   vous="aimeriez",   ils="aimeraient"  },
      subjonctif    = { je="aime",      tu="aimes",      il="aime",      nous="aimions",     vous="aimiez",     ils="aiment"      },
      passe_compose = { je="ai aimé",   tu="as aimé",    il="a aimé",    nous="avons aimé",  vous="avez aimé",  ils="ont aimé"    },
    },
  },
  {
    infinitive = "travailler",
    english    = "to work",
    conjugations = {
      present       = { je="travaille",      tu="travailles",     il="travaille",      nous="travaillons",    vous="travaillez",     ils="travaillent"     },
      imparfait     = { je="travaillais",    tu="travaillais",    il="travaillait",    nous="travaillions",   vous="travailliez",    ils="travaillaient"   },
      futur         = { je="travaillerai",   tu="travailleras",   il="travaillera",    nous="travaillerons",  vous="travaillerez",   ils="travailleront"   },
      conditionnel  = { je="travaillerais",  tu="travaillerais",  il="travaillerait",  nous="travaillerions", vous="travailleriez",  ils="travailleraient" },
      subjonctif    = { je="travaille",      tu="travailles",     il="travaille",      nous="travaillions",   vous="travailliez",    ils="travaillent"     },
      passe_compose = { je="ai travaillé",   tu="as travaillé",   il="a travaillé",    nous="avons travaillé",vous="avez travaillé", ils="ont travaillé"   },
    },
  },
  {
    infinitive = "finir",
    english    = "to finish",
    conjugations = {
      present       = { je="finis",      tu="finis",      il="finit",      nous="finissons",    vous="finissez",    ils="finissent"    },
      imparfait     = { je="finissais",  tu="finissais",  il="finissait",  nous="finissions",   vous="finissiez",   ils="finissaient"  },
      futur         = { je="finirai",    tu="finiras",    il="finira",     nous="finirons",     vous="finirez",     ils="finiront"     },
      conditionnel  = { je="finirais",   tu="finirais",   il="finirait",   nous="finirions",    vous="finiriez",    ils="finiraient"   },
      subjonctif    = { je="finisse",    tu="finisses",   il="finisse",    nous="finissions",   vous="finissiez",   ils="finissent"    },
      passe_compose = { je="ai fini",    tu="as fini",    il="a fini",     nous="avons fini",   vous="avez fini",   ils="ont fini"     },
    },
  },
  {
    infinitive = "vendre",
    english    = "to sell",
    conjugations = {
      present       = { je="vends",     tu="vends",     il="vend",      nous="vendons",     vous="vendez",     ils="vendent"     },
      imparfait     = { je="vendais",   tu="vendais",   il="vendait",   nous="vendions",    vous="vendiez",    ils="vendaient"   },
      futur         = { je="vendrai",   tu="vendras",   il="vendra",    nous="vendrons",    vous="vendrez",    ils="vendront"    },
      conditionnel  = { je="vendrais",  tu="vendrais",  il="vendrait",  nous="vendrions",   vous="vendriez",   ils="vendraient"  },
      subjonctif    = { je="vende",     tu="vendes",    il="vende",     nous="vendions",    vous="vendiez",    ils="vendent"     },
      passe_compose = { je="ai vendu",  tu="as vendu",  il="a vendu",   nous="avons vendu", vous="avez vendu", ils="ont vendu"   },
    },
  },
  {
    infinitive = "être",
    english    = "to be",
    conjugations = {
      present       = { je="suis",    tu="es",      il="est",     nous="sommes",    vous="êtes",      ils="sont"     },
      imparfait     = { je="étais",   tu="étais",   il="était",   nous="étions",    vous="étiez",     ils="étaient"  },
      futur         = { je="serai",   tu="seras",   il="sera",    nous="serons",    vous="serez",     ils="seront"   },
      conditionnel  = { je="serais",  tu="serais",  il="serait",  nous="serions",   vous="seriez",    ils="seraient" },
      subjonctif    = { je="sois",    tu="sois",    il="soit",    nous="soyons",    vous="soyez",     ils="soient"   },
      passe_compose = { je="ai été",  tu="as été",  il="a été",   nous="avons été", vous="avez été",  ils="ont été"  },
    },
  },
  {
    infinitive = "avoir",
    english    = "to have",
    conjugations = {
      present       = { je="ai",      tu="as",      il="a",       nous="avons",     vous="avez",      ils="ont"      },
      imparfait     = { je="avais",   tu="avais",   il="avait",   nous="avions",    vous="aviez",     ils="avaient"  },
      futur         = { je="aurai",   tu="auras",   il="aura",    nous="aurons",    vous="aurez",     ils="auront"   },
      conditionnel  = { je="aurais",  tu="aurais",  il="aurait",  nous="aurions",   vous="auriez",    ils="auraient" },
      subjonctif    = { je="aie",     tu="aies",    il="ait",     nous="ayons",     vous="ayez",      ils="aient"    },
      passe_compose = { je="ai eu",   tu="as eu",   il="a eu",    nous="avons eu",  vous="avez eu",   ils="ont eu"   },
    },
  },
  {
    infinitive = "aller",
    english    = "to go",
    conjugations = {
      present       = { je="vais",         tu="vas",          il="va",           nous="allons",          vous="allez",          ils="vont"          },
      imparfait     = { je="allais",        tu="allais",       il="allait",       nous="allions",         vous="alliez",         ils="allaient"      },
      futur         = { je="irai",          tu="iras",         il="ira",          nous="irons",           vous="irez",           ils="iront"         },
      conditionnel  = { je="irais",         tu="irais",        il="irait",        nous="irions",          vous="iriez",          ils="iraient"       },
      subjonctif    = { je="aille",         tu="ailles",       il="aille",        nous="allions",         vous="alliez",         ils="aillent"       },
      passe_compose = { je="suis allé",     tu="es allé",      il="est allé",     nous="sommes allés",    vous="êtes allés",     ils="sont allés"    },
    },
  },
  {
    infinitive = "faire",
    english    = "to do / to make",
    conjugations = {
      present       = { je="fais",     tu="fais",     il="fait",     nous="faisons",    vous="faites",     ils="font"      },
      imparfait     = { je="faisais",  tu="faisais",  il="faisait",  nous="faisions",   vous="faisiez",    ils="faisaient" },
      futur         = { je="ferai",    tu="feras",    il="fera",     nous="ferons",     vous="ferez",      ils="feront"    },
      conditionnel  = { je="ferais",   tu="ferais",   il="ferait",   nous="ferions",    vous="feriez",     ils="feraient"  },
      subjonctif    = { je="fasse",    tu="fasses",   il="fasse",    nous="fassions",   vous="fassiez",    ils="fassent"   },
      passe_compose = { je="ai fait",  tu="as fait",  il="a fait",   nous="avons fait", vous="avez fait",  ils="ont fait"  },
    },
  },
  {
    infinitive = "venir",
    english    = "to come",
    conjugations = {
      present       = { je="viens",       tu="viens",       il="vient",       nous="venons",         vous="venez",         ils="viennent"      },
      imparfait     = { je="venais",      tu="venais",      il="venait",      nous="venions",        vous="veniez",        ils="venaient"      },
      futur         = { je="viendrai",    tu="viendras",    il="viendra",     nous="viendrons",      vous="viendrez",      ils="viendront"     },
      conditionnel  = { je="viendrais",   tu="viendrais",   il="viendrait",   nous="viendrions",     vous="viendriez",     ils="viendraient"   },
      subjonctif    = { je="vienne",      tu="viennes",     il="vienne",      nous="venions",        vous="veniez",        ils="viennent"      },
      passe_compose = { je="suis venu",   tu="es venu",     il="est venu",    nous="sommes venus",   vous="êtes venus",    ils="sont venus"    },
    },
  },
  {
    infinitive = "prendre",
    english    = "to take",
    conjugations = {
      present       = { je="prends",     tu="prends",     il="prend",      nous="prenons",     vous="prenez",     ils="prennent"    },
      imparfait     = { je="prenais",    tu="prenais",    il="prenait",    nous="prenions",    vous="preniez",    ils="prenaient"   },
      futur         = { je="prendrai",   tu="prendras",   il="prendra",    nous="prendrons",   vous="prendrez",   ils="prendront"   },
      conditionnel  = { je="prendrais",  tu="prendrais",  il="prendrait",  nous="prendrions",  vous="prendriez",  ils="prendraient" },
      subjonctif    = { je="prenne",     tu="prennes",    il="prenne",     nous="prenions",    vous="preniez",    ils="prennent"    },
      passe_compose = { je="ai pris",    tu="as pris",    il="a pris",     nous="avons pris",  vous="avez pris",  ils="ont pris"    },
    },
  },
  {
    infinitive = "pouvoir",
    english    = "to be able to / can",
    conjugations = {
      present       = { je="peux",      tu="peux",      il="peut",      nous="pouvons",     vous="pouvez",      ils="peuvent"     },
      imparfait     = { je="pouvais",   tu="pouvais",   il="pouvait",   nous="pouvions",    vous="pouviez",     ils="pouvaient"   },
      futur         = { je="pourrai",   tu="pourras",   il="pourra",    nous="pourrons",    vous="pourrez",     ils="pourront"    },
      conditionnel  = { je="pourrais",  tu="pourrais",  il="pourrait",  nous="pourrions",   vous="pourriez",    ils="pourraient"  },
      subjonctif    = { je="puisse",    tu="puisses",   il="puisse",    nous="puissions",   vous="puissiez",    ils="puissent"    },
      passe_compose = { je="ai pu",     tu="as pu",     il="a pu",      nous="avons pu",    vous="avez pu",     ils="ont pu"      },
    },
  },
  {
    infinitive = "vouloir",
    english    = "to want",
    conjugations = {
      present       = { je="veux",       tu="veux",       il="veut",       nous="voulons",      vous="voulez",       ils="veulent"      },
      imparfait     = { je="voulais",    tu="voulais",    il="voulait",    nous="voulions",     vous="vouliez",      ils="voulaient"    },
      futur         = { je="voudrai",    tu="voudras",    il="voudra",     nous="voudrons",     vous="voudrez",      ils="voudront"     },
      conditionnel  = { je="voudrais",   tu="voudrais",   il="voudrait",   nous="voudrions",    vous="voudriez",     ils="voudraient"   },
      subjonctif    = { je="veuille",    tu="veuilles",   il="veuille",    nous="voulions",     vous="vouliez",      ils="veuillent"    },
      passe_compose = { je="ai voulu",   tu="as voulu",   il="a voulu",    nous="avons voulu",  vous="avez voulu",   ils="ont voulu"    },
    },
  },
  {
    infinitive = "devoir",
    english    = "to have to / must",
    conjugations = {
      present       = { je="dois",      tu="dois",      il="doit",      nous="devons",      vous="devez",       ils="doivent"     },
      imparfait     = { je="devais",    tu="devais",    il="devait",    nous="devions",     vous="deviez",      ils="devaient"    },
      futur         = { je="devrai",    tu="devras",    il="devra",     nous="devrons",     vous="devrez",      ils="devront"     },
      conditionnel  = { je="devrais",   tu="devrais",   il="devrait",   nous="devrions",    vous="devriez",     ils="devraient"   },
      subjonctif    = { je="doive",     tu="doives",    il="doive",     nous="devions",     vous="deviez",      ils="doivent"     },
      passe_compose = { je="ai dû",     tu="as dû",     il="a dû",      nous="avons dû",    vous="avez dû",     ils="ont dû"      },
    },
  },
  {
    infinitive = "savoir",
    english    = "to know",
    conjugations = {
      present       = { je="sais",      tu="sais",      il="sait",      nous="savons",      vous="savez",       ils="savent"      },
      imparfait     = { je="savais",    tu="savais",    il="savait",    nous="savions",     vous="saviez",      ils="savaient"    },
      futur         = { je="saurai",    tu="sauras",    il="saura",     nous="saurons",     vous="saurez",      ils="sauront"     },
      conditionnel  = { je="saurais",   tu="saurais",   il="saurait",   nous="saurions",    vous="sauriez",     ils="sauraient"   },
      subjonctif    = { je="sache",     tu="saches",    il="sache",     nous="sachions",    vous="sachiez",     ils="sachent"     },
      passe_compose = { je="ai su",     tu="as su",     il="a su",      nous="avons su",    vous="avez su",     ils="ont su"      },
    },
  },
  {
    infinitive = "partir",
    english    = "to leave / to depart",
    conjugations = {
      present       = { je="pars",         tu="pars",        il="part",        nous="partons",         vous="partez",         ils="partent"        },
      imparfait     = { je="partais",      tu="partais",     il="partait",     nous="partions",        vous="partiez",        ils="partaient"      },
      futur         = { je="partirai",     tu="partiras",    il="partira",     nous="partirons",       vous="partirez",       ils="partiront"      },
      conditionnel  = { je="partirais",    tu="partirais",   il="partirait",   nous="partirions",      vous="partiriez",      ils="partiraient"    },
      subjonctif    = { je="parte",        tu="partes",      il="parte",       nous="partions",        vous="partiez",        ils="partent"        },
      passe_compose = { je="suis parti",   tu="es parti",    il="est parti",   nous="sommes partis",   vous="êtes partis",    ils="sont partis"    },
    },
  },
  {
    infinitive = "sortir",
    english    = "to go out / to exit",
    conjugations = {
      present       = { je="sors",         tu="sors",        il="sort",        nous="sortons",         vous="sortez",         ils="sortent"        },
      imparfait     = { je="sortais",      tu="sortais",     il="sortait",     nous="sortions",        vous="sortiez",        ils="sortaient"      },
      futur         = { je="sortirai",     tu="sortiras",    il="sortira",     nous="sortirons",       vous="sortirez",       ils="sortiront"      },
      conditionnel  = { je="sortirais",    tu="sortirais",   il="sortirait",   nous="sortirions",      vous="sortiriez",      ils="sortiraient"    },
      subjonctif    = { je="sorte",        tu="sortes",      il="sorte",       nous="sortions",        vous="sortiez",        ils="sortent"        },
      passe_compose = { je="suis sorti",   tu="es sorti",    il="est sorti",   nous="sommes sortis",   vous="êtes sortis",    ils="sont sortis"    },
    },
  },
  {
    infinitive = "mettre",
    english    = "to put / to place",
    conjugations = {
      present       = { je="mets",      tu="mets",      il="met",       nous="mettons",     vous="mettez",     ils="mettent"     },
      imparfait     = { je="mettais",   tu="mettais",   il="mettait",   nous="mettions",    vous="mettiez",    ils="mettaient"   },
      futur         = { je="mettrai",   tu="mettras",   il="mettra",    nous="mettrons",    vous="mettrez",    ils="mettront"    },
      conditionnel  = { je="mettrais",  tu="mettrais",  il="mettrait",  nous="mettrions",   vous="mettriez",   ils="mettraient"  },
      subjonctif    = { je="mette",     tu="mettes",    il="mette",     nous="mettions",    vous="mettiez",    ils="mettent"     },
      passe_compose = { je="ai mis",    tu="as mis",    il="a mis",     nous="avons mis",   vous="avez mis",   ils="ont mis"     },
    },
  },
  {
    infinitive = "dire",
    english    = "to say / to tell",
    conjugations = {
      present       = { je="dis",       tu="dis",       il="dit",       nous="disons",      vous="dites",      ils="disent"      },
      imparfait     = { je="disais",    tu="disais",    il="disait",    nous="disions",     vous="disiez",     ils="disaient"    },
      futur         = { je="dirai",     tu="diras",     il="dira",      nous="dirons",      vous="direz",      ils="diront"      },
      conditionnel  = { je="dirais",    tu="dirais",    il="dirait",    nous="dirions",     vous="diriez",     ils="diraient"    },
      subjonctif    = { je="dise",      tu="dises",     il="dise",      nous="disions",     vous="disiez",     ils="disent"      },
      passe_compose = { je="ai dit",    tu="as dit",    il="a dit",     nous="avons dit",   vous="avez dit",   ils="ont dit"     },
    },
  },
  {
    infinitive = "voir",
    english    = "to see",
    conjugations = {
      present       = { je="vois",      tu="vois",      il="voit",      nous="voyons",      vous="voyez",      ils="voient"      },
      imparfait     = { je="voyais",    tu="voyais",    il="voyait",    nous="voyions",     vous="voyiez",     ils="voyaient"    },
      futur         = { je="verrai",    tu="verras",    il="verra",     nous="verrons",     vous="verrez",     ils="verront"     },
      conditionnel  = { je="verrais",   tu="verrais",   il="verrait",   nous="verrions",    vous="verriez",    ils="verraient"   },
      subjonctif    = { je="voie",      tu="voies",     il="voie",      nous="voyions",     vous="voyiez",     ils="voient"      },
      passe_compose = { je="ai vu",     tu="as vu",     il="a vu",      nous="avons vu",    vous="avez vu",    ils="ont vu"      },
    },
  },
}

return M
