<template>
  <div class="layout-px-spacing">
      <portal to="breadcrumb">
          <ul class="navbar-nav flex-row">
              <li>
                  <div class="page-header">
                      <nav class="breadcrumb-one" aria-label="breadcrumb">
                          <ol class="breadcrumb">
                              <li class="breadcrumb-item">
                                  <a href="javascript:;">{{ $t('packages') }}</a>
                              </li>
                              <li class="breadcrumb-item active" aria-current="page">
                                  <span>{{ $t('create') }}</span>
                              </li>
                          </ol>
                      </nav>
                  </div>
              </li>
          </ul>
      </portal>

      <div class="container-fluid">
          <div class="row">
              <div id="flFormsGrid" class="col-lg-12 layout-spacing">
                  <div class="statbox panel box box-shadow">
                      <div class="panel-heading">
                          <div class="row">
                              <div class="col-xl-12 col-md-12 col-sm-12 col-12">
                                  <h4>{{ $t('create_package') }}</h4>
                              </div>
                          </div>
                      </div>
                      <div class="panel-body">
                          <b-form>
                              <b-form-row class="mb-4">
                                  <b-form-group :label="$t('Title')" class="col-md-6">
                                      <b-input type="text"
                                               :class="errors.title ? 'form-control is-invalid' : 'form-control'"
                                               :placeholder="$t('Enter the Package Title')"
                                               v-model="title" />
                                      <small v-if="errors.title" class="text-danger">{{ errors.title[0] }}</small>
                                  </b-form-group>

                                  <b-form-group :label="$t('Price')" class="col-md-6">
                                      <b-input type="number" step="0.01"
                                               :class="errors.price ? 'form-control is-invalid' : 'form-control'"
                                               :placeholder="$t('Enter the Package Price')"
                                               v-model="price" />
                                      <small v-if="errors.price" class="text-danger">{{ errors.price[0] }}</small>
                                  </b-form-group>
                              </b-form-row>

                              <b-form-row class="mb-4">
                                  <b-form-group :label="$t('Duration')" class="col-md-6">
                                      <b-input type="text"
                                               :class="errors.duration ? 'form-control is-invalid' : 'form-control'"
                                               :placeholder="$t('(example 14 Days)')"
                                               v-model="duration" />
                                      <small v-if="errors.duration" class="text-danger">{{ errors.duration[0] }}</small>
                                  </b-form-group>

                                  <b-form-group class="col-md-6">
                                      <label for="input_file_image">{{ $t('image (width 650pixels height 700pixels)') }}</label>
                                      <input id="input_file_image" type="file" class="form-control"
                                             @change="onImageChange" accept="image/*" />
                                      <small v-if="errors.image" class="text-danger">{{ errors.image[0] }}</small>
                                  </b-form-group>
                              </b-form-row>

                              <b-form-row class="mb-4">
                                  <b-form-group :label="$t('Description')" class="col-md-6">
                                      <b-textarea rows="3"
                                                  :class="errors.description ? 'form-control is-invalid' : 'form-control'"
                                                  :placeholder="$t('Enter the short description')"
                                                  v-model="description" />
                                      <small v-if="errors.description" class="text-danger">{{ errors.description[0] }}</small>
                                  </b-form-group>

                                  <!-- Updated longdescription section with topics and points -->
                                  <b-form-group :label="$t('Longdescription')" class="col-md-6">
                                    <div v-for="(section, index) in longdescription" :key="index" class="mb-3 border p-3 rounded">
                                      <b-input
                                        v-model="section.topic"
                                        :placeholder="$t('Enter topic title')"
                                        class="mb-2"
                                      />
                                      <div v-for="(point, pIndex) in section.points" :key="pIndex" class="d-flex mb-2">
                                        <b-input
                                          v-model="section.points[pIndex]"
                                          :placeholder="$t('Enter a point')"
                                          class="flex-grow-1 mr-2"
                                        />
                                        <b-button size="sm" variant="danger" @click="removePoint(index, pIndex)">-</b-button>
                                      </div>
                                      <b-button size="sm" variant="success" @click="addPoint(index)">{{ $t('Add Point') }}</b-button>
                                      <b-button size="sm" variant="danger" class="ml-2" @click="removeTopic(index)">{{ $t('Remove Topic') }}</b-button>
                                    </div>
                                    <b-button variant="primary" @click="addTopic">{{ $t('Add New Topic') }}</b-button>
                                    <small v-if="errors.longdescription" class="text-danger">{{ errors.longdescription[0] }}</small>
                                  </b-form-group>
                              </b-form-row>

                              <b-form-row class="mb-4">
                                 <b-form-group :label="$t('Locations')" class="col-md-12">
                                  <div class="d-flex mb-2">
                                        <b-input
                                        v-model="newLocation"
                                        :placeholder="$t('Enter a location')"
                                        class="mr-2"
                                        />
                                      <b-button variant="success" @click="addLocation" :disabled="locations.length >= 10 || !newLocation">
                                            {{ $t('Add') }}
                                      </b-button>
                                  </div>
                               <ul class="list-group">
                                    <li
                                     class="list-group-item d-flex justify-content-between align-items-center"
                                     v-for="(loc, index) in locations"
                                    :key="index"
                                       >
                                     {{ loc }}
                                 <b-button size="sm" variant="danger" @click="removeLocation(index)">
                                    {{ $t('Remove') }}
                                 </b-button>
                                   </li>
                              </ul>
                                 <small v-if="errors.locations" class="text-danger">{{ errors.locations[0] }}</small>
                                  </b-form-group>
                              </b-form-row>
                              <b-form-row class="mb-4">
                              <b-form-group :label="$t('Google Maps Embed URL (optional)')" class="col-md-12">
                              <b-input
                                v-model="mapUrl"
                              :placeholder="$t('Enter a Google Maps embed URL')"/>
                              <small v-if="errors.map_url" class="text-danger">{{ errors.map_url[0] }}</small>
                          </b-form-group>
                      </b-form-row>

<b-form-row class="mb-4">
<b-form-group :label="$t('Includes')" class="col-md-12">
  <div class="d-flex mb-2">
    <b-input
      v-model="newInclude"
      :placeholder="$t('Enter an included item')"
      class="mr-2"
    />
    <b-button variant="success" @click="addInclude" :disabled="!newInclude">
      {{ $t('Add') }}
    </b-button>
  </div>
  <ul class="list-group">
    <li
      class="list-group-item d-flex justify-content-between align-items-center"
      v-for="(item, index) in includes"
      :key="'include-' + index"
    >
      {{ item }}
      <b-button size="sm" variant="danger" @click="removeInclude(index)">
        {{ $t('Remove') }}
      </b-button>
    </li>
  </ul>
</b-form-group>
</b-form-row>

<b-form-row class="mb-4">
<b-form-group :label="$t('Not Included')" class="col-md-12">
  <div class="d-flex mb-2">
    <b-input
      v-model="newNonInclude"
      :placeholder="$t('Enter a non-included item')"
      class="mr-2"
    />
    <b-button variant="success" @click="addNonInclude" :disabled="!newNonInclude">
      {{ $t('Add') }}
    </b-button>
  </div>
  <ul class="list-group">
    <li
      class="list-group-item d-flex justify-content-between align-items-center"
      v-for="(item, index) in nonIncludes"
      :key="'non-include-' + index"
    >
      {{ item }}
      <b-button size="sm" variant="danger" @click="removeNonInclude(index)">
        {{ $t('Remove') }}
      </b-button>
    </li>
  </ul>
</b-form-group>
</b-form-row>

                              <div class="d-flex flex-row justify-content-end">
                                  <b-button v-if="!isLoading" variant="primary" class="my-4"
                                            @click="createPackage">{{ $t('submit') }}</b-button>
                                  <b-button v-else type="button" class="btn btn-primary my-4" disabled>
                                      <span class="spinner-border text-white align-self-center loader-sm"></span>
                                  </b-button>
                              </div>
                          </b-form>
                      </div>
                  </div>
              </div>
          </div>
      </div>
  </div>
</template>
<script>
export default {
  name: "CreatePackages",

  data() {
    return {
      title: "",
      description: "",
      errors: {},
      
      longdescription: [
        {
          topic: "",
          points: [""],
        },
      ],
      price: "",
      duration: "",
      image: null,
      mapUrl: '',
      errors: {}, 
      isLoading: false,
      locations: [],
      newLocation: "",

      includes: [],
      newInclude: "",

      newNonInclude: "",
      nonIncludes: [],
    };
  },

  methods: {
    addNonInclude() {
      this.nonIncludes.push(this.newNonInclude);
      this.newNonInclude = "";
    },
    removeNonInclude(index) {
      this.nonIncludes.splice(index, 1);
    },

    addInclude() {
      if (this.newInclude) {
        this.includes.push(this.newInclude);
        this.newInclude = "";
      }
    },
    removeInclude(index) {
      this.includes.splice(index, 1);
    },

    addLocation() {
      if (this.newLocation && this.locations.length < 10) {
        this.locations.push(this.newLocation);
        this.newLocation = "";
      }
    },
    removeLocation(index) {
      this.locations.splice(index, 1);
    },

    addTopic() {
      this.longdescription.push({
        topic: "",
        points: [""],
      });
    },
    removeTopic(index) {
      this.longdescription.splice(index, 1);
    },
    addPoint(topicIndex) {
      this.longdescription[topicIndex].points.push("");
    },
    removePoint(topicIndex, pointIndex) {
      this.longdescription[topicIndex].points.splice(pointIndex, 1);
      // If no points left, keep at least one empty input
      if (this.longdescription[topicIndex].points.length === 0) {
        this.longdescription[topicIndex].points.push("");
      }
    },

    resetForm() {
      this.title = '';
      this.description = '';
      this.longdescription = [
        {
          topic: "",
          points: [""],
        },
      ];
      this.price = '';
      this.duration = '';
      this.image = null;
      this.errors = {};
      this.locations = [];
      this.newLocation = "";
      this.includes = [];
      this.newInclude = "";
      this.nonIncludes = [];
      this.newNonInclude = "";
      this.mapUrl = '';
    },

    onImageChange(e) {
      const file = e.target.files[0];
      if (file) {
        this.image = file;
      }
    },

    async createPackage() {
      this.errors = {};
      this.isLoading = true;

      const formData = new FormData();
      formData.append("title", this.title);
      formData.append("description", this.description);

      // Convert longdescription array to JSON string before sending
      formData.append("longdescription", JSON.stringify(this.longdescription));

      formData.append("price", this.price);
      formData.append("duration", this.duration);
      if (this.image) {
        formData.append("image", this.image);
      }
      this.locations.forEach((loc, index) => {
        formData.append(`locations[${index}]`, loc);
      });
      formData.append('map_urls', this.mapUrl);

      this.includes.forEach((item, index) => {
        formData.append(`include[${index}]`, item);
      });
      this.nonIncludes.forEach((item, index) => {
        formData.append(`nonincludes[${index}]`, item);
      });

      try {
        const response = await axios.post("/admin/packages", formData);

        if (response.status === 201) {
          Swal.fire({
            icon: "success",
            title: this.$t('Successfully_created_package'),
            showConfirmButton: false,
            timer: 1500,
          });

          this.resetForm();
          this.$router.push({ name: "packages.index" });
        } else {
          console.error("Unexpected response:", response.data);
        }
      } catch (error) {
        if (error.response && error.response.status === 422) {
          this.errors = error.response.data.errors;
        } else {
          console.error("Unexpected error:", error);
        }
      } finally {
        this.isLoading = false;
      }
    },
  },
};
</script>
