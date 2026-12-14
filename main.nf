#!/usr/bin/env nextflow
/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    annotation-cache/downloadsnpeffcache
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    Github : https://github.com/annotation-cache/downloadsnpeffcache
----------------------------------------------------------------------------------------
*/

/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    IMPORT FUNCTIONS / MODULES / SUBWORKFLOWS / WORKFLOWS
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/

include { SNPEFF_DOWNLOAD         } from './modules/nf-core/snpeff/download'
include { PIPELINE_INITIALISATION } from './subworkflows/local/utils_nfcore_downloadsnpeffcache_pipeline'
include { PIPELINE_COMPLETION     } from './subworkflows/local/utils_nfcore_downloadsnpeffcache_pipeline'
include { getGenomeAttribute      } from 'plugin/nf-core-utils'
include { softwareVersionsToYAML  } from 'plugin/nf-core-utils'

/*
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    RUN MAIN WORKFLOW
~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
*/

params {

    // Params without a default here take it from nextflow.config, which reads them before this block runs

    // ---- Input/output options ----

    // The output directory where the results will be saved. You have to use absolute paths to storage on Cloud infrastructure.
    outdir: String?

    // ---- Reference genome options ----

    // Name of genomes reference.
    genome: String?

    // snpEff DB version.
    snpeff_db: String?

    // ---- Annotation Cache config genome option ----

    // Git commit id for Annotation Cache config.
    custom_ac_config_version: String

    // Base directory for Annotation Cache config.
    custom_ac_config_base: String

    // ---- Institutional config options ----

    // Git commit id for Institutional configs.
    custom_config_version: String

    // Base directory for Institutional configs.
    custom_config_base: String

    // Institutional config name.
    config_profile_name: String?

    // Institutional config description.
    config_profile_description: String?

    // Institutional config contact information.
    config_profile_contact: String?

    // Institutional config URL link.
    config_profile_url: String?

    // ---- Generic options ----

    // Display version and exit.
    version: Boolean = false

    // Method used to save pipeline results to output directory.
    publish_dir_mode: String

    // Email address for completion summary.
    email: String?

    // Email address for completion summary, only when pipeline fails.
    email_on_fail: String?

    // Send plain-text email instead of HTML.
    plaintext_email: Boolean = false

    // Do not use coloured log outputs.
    monochrome_logs: Boolean

    // Boolean whether to validate parameters against the schema at runtime
    validate_params: Boolean = true

    // Suffix to add to the trace report filename. Default is the date and time in the format yyyy-MM-dd_HH-mm-ss.
    trace_report_suffix: String

    // Display the help message.
    // Untyped: --help also takes a param name, e.g. --help snpeff_db
    help = false

    // Display the full detailed help message.
    help_full: Boolean = false

    // Display hidden parameters in the help message (only works when --help or --help_full are provided).
    show_hidden: Boolean = false

    // ---- Set in config, not in the schema ----

    // Genome references, keyed by --genome, set in config
    genomes: Map = [:]
}

workflow {

    main:
    def snpeff_db = params.snpeff_db ?: getGenomeAttribute('snpeff_db')
    // SUBWORKFLOW: Run initialisation tasks
    PIPELINE_INITIALISATION(
        params.version,
        params.validate_params,
        args,
        params.outdir,
        params.genome,
        params.help,
        params.help_full,
        params.show_hidden,
    )

    SNPEFF_DOWNLOAD(
        channel.of(
            [
                [id: "${snpeff_db}"],
                snpeff_db,
            ]
        )
    )

    softwareVersionsToYAML(
        softwareVersions: channel.topic("versions"),
        nextflowVersion: workflow.nextflow.version,
    ).collectFile(
        storeDir: "${params.outdir}/pipeline_info",
        name: 'downloadsnpeffcache_software_versions.yml',
        sort: true,
        newLine: true,
    )

    // SUBWORKFLOW: Run completion tasks
    PIPELINE_COMPLETION(
        params.email,
        params.email_on_fail,
        params.plaintext_email,
        params.outdir,
        params.monochrome_logs,
    )

    publish:
    cache = SNPEFF_DOWNLOAD.out.cache.map { meta, file -> [meta + [path: meta.id], file] }
}

output {
    cache {
        path { meta, path -> path >> meta.path }
    }
}
